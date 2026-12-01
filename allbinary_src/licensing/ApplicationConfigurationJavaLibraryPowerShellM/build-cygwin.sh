#!/usr/bin/env bash

# Checks the PowerShell files the PowerShell converter generated with Windows PowerShell 5.1 (powershell.exe). PowerShell
# resolves the classes a class names when a script is parsed and needs a base class before the classes that extend it,
# so the hand written runtime, the PowerShell sources of the dependencies (META-INF/powershell/src of their jars) and this
# project are joined into one script by jcheck.ps1 (written below): every file is parsed, its classes are sorted so a base
# class comes first, and the joined script is parsed (syntax, unknown types, variables a method never assigns) and then
# run in a fresh powershell.exe, which defines every class (duplicate members, base class problems). The script only
# defines classes: the static constructors and methods do not run.
# An error in a class of this project or the runtime fails the build. A dependency class with an error (a class of an
# optional dependency of a dependency, which is not transitive like Java) is left out and only counted.
# A class of this project replaces a dependency class with the same name like the Java class path.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No PowerShell sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"

echo "PowerShell sources: $(find "$source_dir" -name '*.ps1' | wc -l)"

# A short temporary copy (the Windows 260 character path limit)
short_tree="$(mktemp -d /tmp/psXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/r" "$short_tree/d" "$short_tree/p"
cp -R "$runtime_dir/." "$short_tree/r/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/d/"
fi
cp -R "$source_dir/." "$short_tree/p/"

cat > "$short_tree/jcheck.ps1" <<'JCHECK'
param([string]$Runtime, [string]$Dependencies, [string]$Project, [string]$Joined)
# Joins the runtime, dependency and project PowerShell files into one script (base classes first) and checks it.
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$classes = New-Object 'System.Collections.Generic.Dictionary[string,object]' ([System.StringComparer]::OrdinalIgnoreCase)
$order = New-Object System.Collections.ArrayList
$prelude = New-Object System.Text.StringBuilder
$errors = New-Object System.Collections.ArrayList
$dependencyErrors = New-Object System.Collections.ArrayList
$fileCount = 0

function Write-Problem([object]$class, [string]$text) {
    if ($class.Origin -eq 'd') { [void]$dependencyErrors.Add("$($class.File): $text") } else { [void]$errors.Add("$($class.File): $text") }
}

foreach ($origin in @(@('p', $Project), @('r', $Runtime), @('d', $Dependencies))) {
    if (-not (Test-Path -LiteralPath $origin[1])) { continue }
    $files = @(Get-ChildItem -LiteralPath $origin[1] -Recurse -Filter '*.ps1' | Sort-Object FullName)
    foreach ($file in $files) {
        $fileCount++
        $text = [System.IO.File]::ReadAllText($file.FullName, $utf8)
        $tokens = $null; $parseErrors = $null
        $ast = [System.Management.Automation.Language.Parser]::ParseInput($text, [ref]$tokens, [ref]$parseErrors)
        # A file alone does not know the classes of the other files
        $syntax = @($parseErrors | Where-Object { $_.ErrorId -ne 'TypeNotFound' -and $_.ErrorId -ne 'VariableNotLocal' })
        if ($syntax.Count -gt 0) {
            $line = "$($file.FullName):$($syntax[0].Extent.StartLineNumber): $($syntax[0].ErrorId) $($syntax[0].Message)"
            if ($origin[0] -eq 'd') { [void]$dependencyErrors.Add($line) } else { [void]$errors.Add($line) }
            continue
        }
        foreach ($statement in $ast.EndBlock.Statements) {
            if ($statement -is [System.Management.Automation.Language.TypeDefinitionAst]) {
                if ($classes.ContainsKey($statement.Name)) {
                    $first = $classes[$statement.Name]
                    if ($origin[0] -eq 'p' -and $first.Origin -eq 'p') { [void]$errors.Add("$($file.FullName): class $($statement.Name) is also in $($first.File)") }
                    continue
                }
                $base = ''
                if ($statement.BaseTypes.Count -gt 0) { $base = $statement.BaseTypes[0].TypeName.FullName }
                $class = [pscustomobject]@{ Name = $statement.Name; Base = $base; Text = $statement.Extent.Text; File = $file.FullName; Line = $statement.Extent.StartLineNumber; Origin = $origin[0]; Out = $false; Start = 0; End = 0 }
                $classes[$statement.Name] = $class
                [void]$order.Add($class)
            } elseif ($origin[0] -eq 'r') {
                [void]$prelude.AppendLine($statement.Extent.Text)
            } elseif ($statement -isnot [System.Management.Automation.Language.TypeDefinitionAst]) {
                [void]$errors.Add("$($file.FullName):$($statement.Extent.StartLineNumber): a statement outside a class")
            }
        }
    }
}

# Leaves out a class and the classes that extend it
function Exclude-Class([object]$class, [string]$reason) {
    if ($class.Out) { return }
    $class.Out = $true
    Write-Problem $class $reason
    foreach ($other in $order) {
        if (-not $other.Out -and $other.Base -eq $class.Name) { Exclude-Class $other "base class $($class.Name) left out" }
    }
}

# Base classes first; a base class that is neither a class of the script nor a .NET type leaves the class out
foreach ($class in $order) {
    if ($class.Base -ne '' -and -not $classes.ContainsKey($class.Base) -and -not ($class.Base -as [type])) {
        Exclude-Class $class "unknown base class $($class.Base)"
    }
}

for ($pass = 1; $pass -le 60; $pass++) {
    $sorted = New-Object System.Collections.ArrayList
    $done = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    $remaining = @($order | Where-Object { -not $_.Out })
    while ($remaining.Count -gt 0) {
        $next = @($remaining | Where-Object { $_.Base -eq '' -or -not $classes.ContainsKey($_.Base) -or $done.Contains($_.Base) })
        if ($next.Count -eq 0) {
            foreach ($class in $remaining) { Exclude-Class $class "base class cycle" }
            break
        }
        foreach ($class in $next) { [void]$sorted.Add($class); [void]$done.Add($class.Name) }
        $remaining = @($remaining | Where-Object { -not $done.Contains($_.Name) -and -not $_.Out })
    }
    $builder = New-Object System.Text.StringBuilder
    $lineNumber = 1
    foreach ($class in $sorted) {
        $class.Start = $lineNumber
        [void]$builder.Append($class.Text).Append("`n`n")
        $lineNumber += ($class.Text.Split("`n").Count) + 1
        $class.End = $lineNumber - 1
    }
    [void]$builder.Append($prelude.ToString())
    $script = $builder.ToString()
    if ($Joined -ne '') { [System.IO.File]::WriteAllText($Joined, $script, $utf8) }

    $found = @()
    $tokens = $null; $parseErrors = $null
    [void][System.Management.Automation.Language.Parser]::ParseInput($script, [ref]$tokens, [ref]$parseErrors)
    if ($parseErrors.Count -gt 0) {
        $found = @($parseErrors)
    } else {
        try {
            . ([scriptblock]::Create($script))
            break
        } catch [System.Management.Automation.ParseException] {
            $found = @($_.Exception.Errors)
        } catch {
            [void]$errors.Add("defining the classes: $($_.Exception.Message)")
            break
        }
    }
    if ($found.Count -eq 0) { break }
    $excluded = 0
    foreach ($problem in $found) {
        $line = $problem.Extent.StartLineNumber
        $class = $sorted | Where-Object { $line -ge $_.Start -and $line -le $_.End } | Select-Object -First 1
        $text = "$($problem.ErrorId) $($problem.Message) ($($problem.Extent.Text))"
        if ($null -eq $class) { [void]$errors.Add("joined script line ${line}: $text"); continue }
        if (-not $class.Out) {
            Exclude-Class $class ("{0}: {1}" -f ($class.Line + $line - $class.Start), $text)
            $excluded++
        } else {
            Write-Problem $class ("{0}: {1}" -f ($class.Line + $line - $class.Start), $text)
        }
    }
    if ($excluded -eq 0) { [void]$errors.Add('the check could not leave out the classes with errors'); break }
}

$projectClasses = @($order | Where-Object { $_.Origin -eq 'p' }).Count
"PowerShell check: $fileCount files, $($order.Count) classes ($projectClasses project), $(@($order | Where-Object { $_.Out -and $_.Origin -eq 'd' }).Count) dependency classes left out"
foreach ($line in $dependencyErrors) { "PSCHECK DEPENDENCY $line" }
foreach ($line in $errors) { "PSCHECK ERROR $line" }
if ($errors.Count -gt 0) { exit 1 }
exit 0
JCHECK

joined=""
if [ -n "${PSCHECK_JOINED:-}" ]; then joined="$(cygpath -w "$PSCHECK_JOINED")"; fi
output="$("$compiler" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "$(cygpath -w "$short_tree/jcheck.ps1")" \
    -Runtime "$(cygpath -w "$short_tree/r")" -Dependencies "$(cygpath -w "$short_tree/d")" -Project "$(cygpath -w "$short_tree/p")" -Joined "$joined" < /dev/null 2>&1 | tr -d '\r')"
status=$?
echo "$output" | grep -v '^PSCHECK DEPENDENCY' | grep -v '^PSCHECK ERROR'
dependency_problems="$(echo "$output" | grep -c '^PSCHECK DEPENDENCY')"
if [ "$dependency_problems" != "0" ]; then
    echo "PowerShell dependency classes left out (optional dependencies): $dependency_problems"
    # PSCHECK_ALL=1 (scratch module checks): every left out class, so one round of the optional dependency adder sees all
    if [ "${PSCHECK_ALL:-}" = "1" ]; then
        echo "$output" | grep '^PSCHECK DEPENDENCY'
    else
        echo "$output" | grep '^PSCHECK DEPENDENCY' | head -5
    fi
fi
# (grep -q on a here string: echo | grep -q under pipefail fails with SIGPIPE when the output is long)
problems="$(echo "$output" | grep '^PSCHECK ERROR')"
if [ -z "$problems" ] && grep -q '^PowerShell check: ' <<< "$output"; then
    echo "PowerShell loaded: $artifact"
    exit 0
fi
echo "$problems" | sed "s#$(cygpath -w "$short_tree" | sed 's/\\/\\\\/g')##g"
echo "PowerShell build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
