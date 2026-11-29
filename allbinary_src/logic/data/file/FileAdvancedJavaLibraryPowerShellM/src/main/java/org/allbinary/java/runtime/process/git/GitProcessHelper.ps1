# Generated Code Do Not Modify
# package org.allbinary.java.runtime.process.git

class GitProcessHelper : JObject {
    [object] $trackedStrings = $null
    static [object] $instance = $null

    static GitProcessHelper() {
        [GitProcessHelper]::instance = [GitProcessHelper]::new().jinit_GitProcessHelper_0()
    }

    [void] initFields_GitProcessHelper() {
        $this.trackedStrings = [TrackedStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [GitProcessHelper]::instance
        return $null
    }
    [object] jinit_GitProcessHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_GitProcessHelper()
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $THIS_IS_SLOW = 'This is slow consider path exclusion instead'
        $logUtil.putF_3($THIS_IS_SLOW, $this, $commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] trackedFiles_2($rootAsString, $pathspec) {
        return $this.trackedFiles_3($rootAsString, $pathspec, '.java')
        return $null
    }
    [object] trackedFiles_3($rootAsString, $pathspec, $suffix) {
        $process = [ProcessBuilder]::new().jinit_ProcessBuilder_7($this.trackedStrings.GIT_COMMAND, $this.trackedStrings.CHANGE_DIRECTORY_OPTION, $rootAsString, $this.trackedStrings.LIST_FILES_COMMAND, $this.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, $this.trackedStrings.PATHSPEC_SEPARATOR, $pathspec).redirectError_1([ProcessBuilder]::Redirect.INHERIT).start_0()
        $output = $process.getInputStream_0().readAllBytes_0()
        $exitCode = $process.waitFor_0()
        if (($exitCode -ne 0)) {
            throw [JR]::throwable([IllegalStateException]::new().jinit_IllegalStateException_1([StringMaker]::new().jinit_StringMaker_0().append_1('git ls-files failed for ').append_1($rootAsString).append_1(' with exit code ').appendint_1($exitCode).toString_0()))
        }
        $files = [ArrayList]::new().jinit_ArrayList_0()
        $start = 0
        $relativePath = $null
        $index = 0
        for (; ($index -lt $output.Length); $index++) {
            if (($output[$index] -eq 0)) {
                $relativePath = [JString]::newString_4($output, $start, [JR]::i32($index - $start), [StandardCharsets]::UTF_8)
                if ($relativePath.endsWith_1($suffix)) {
                    $files.add_1($relativePath)
                }
                $start = [JR]::i32($index + 1)
            }
        }
        return $files
        return $null
    }
    [object] isTracked_1($file) {
        try {
            $nativeFile = [AbFileNativeUtil]::get_1($file)
            $parentFile = $nativeFile.getParentFile_0()
            $process = [ProcessBuilder]::new().jinit_ProcessBuilder_7($this.trackedStrings.GIT_COMMAND, $this.trackedStrings.CHANGE_DIRECTORY_OPTION, $parentFile.getPath_0(), $this.trackedStrings.LIST_FILES_COMMAND, $this.trackedStrings.ERROR_UNMATCH_OPTION, $this.trackedStrings.PATHSPEC_SEPARATOR, $nativeFile.getName_0()).redirectErrorStream_1($true).start_0()
            $process.getInputStream_0().readAllBytes_0()
            return ([JR]::eq($process.waitFor_0(), 0))
        } catch {
            $jcaughtN78885 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78885, [Exception])) {
                $e = $jcaughtN78885
            return $false
            } else {
                throw $jcaughtN78885
            }
        }
        return $null
    }
}


