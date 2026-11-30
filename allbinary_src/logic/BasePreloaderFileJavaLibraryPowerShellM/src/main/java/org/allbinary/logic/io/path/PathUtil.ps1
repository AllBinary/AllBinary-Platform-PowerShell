# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class PathUtil : JObject {
    [object] $abPathData = $null
    [object] $filePathData = $null
    static [object] $instance = $null

    static PathUtil() {
        [PathUtil]::instance = [PathUtil]::new().jinit_PathUtil_0()
    }

    [void] initFields_PathUtil() {
        $this.abPathData = [AbPathData]::getInstance_0()
        $this.filePathData = [FilePathData]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PathUtil]::instance
        return $null
    }
    [object] jinit_PathUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathUtil()
        return $this
    }
    [object] getExtensionWithAbFilePath_1($abFilePath) {
        return $this.abPathData.getExtension_1($abFilePath.toString_0())
        return $null
    }
    [object] getExtensionWithAbPath_1($abPath) {
        return $this.abPathData.getExtension_1($abPath.toString_0())
        return $null
    }
    [object] getWithoutExtensionWithAbFilePath_1($abFilePath) {
        return $this.getWithoutExtension_1($abFilePath.toString_0())
        return $null
    }
    [object] getWithoutExtensionWithAbPath_1($abPath) {
        return $this.getWithoutExtension_1($abPath.toString_0())
        return $null
    }
    [object] getWithoutExtension_1($filePath) {
        $indexOfFileExtensionDelmiter = $this.abPathData.getExtensionIndex_1($filePath)
        $pathWithoutExtension = $filePath
        if (($indexOfFileExtensionDelmiter -ge 0)) {
            $pathWithoutExtension = $filePath.substring_2(0, $indexOfFileExtensionDelmiter)
        }
        return $pathWithoutExtension
        return $null
    }
    [object] isValid_1($path) {
        if ($this.isValidStart_1($path)) {
            if ($this.isValidEnd_1($path)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] isValidStart_1($path) {
        if ((([JR]::eq($path.charAt_1(0), $this.abPathData.SEPARATORCHAR)) -or ([JR]::eq($path.charAt_1(0), 46)))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isValidEnd_1($path) {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($path)) {
            return $false
        }
        if (([JR]::eq($path.charAt_1([JR]::i32($path.length_0() - 1)), $this.abPathData.SEPARATORCHAR))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] adjustStart_1($path) {
        if ((-not $this.isValidStart_1($path))) {
            $path = ($this.abPathData.SEPARATOR + $path)
        }
        return $path
        return $null
    }
    [object] adjustEnd_1($path) {
        if ((-not $this.isValidEnd_1($path))) {
            $path = ($path + $this.abPathData.SEPARATOR)
        }
        return $path
        return $null
    }
    [object] adjust_1($path) {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($path)) {
            return $this.abPathData.SEPARATOR
        }
        if (($path.indexOf_1("\") -ge 0)) {
            $path = $path.replace_2(92, $this.abPathData.SEPARATORCHAR)
        }
        return $path
        return $null
    }
    [object] removeNameFromPath_1($path) {
        $endIndex = $path.lastIndexOf_1($this.abPathData.SEPARATOR)
        if (($endIndex -lt 0)) {
            $endIndex = $path.lastIndexOf_1($this.filePathData.SEPARATORCHAR)
        }
        if (($endIndex -lt 0)) {
            return [AbPath]::createAbPath_0()
        }
        if (($path.length_0() -eq [JR]::i32($endIndex + 1))) {
            return $this.removeNameFromPath_1($path.substring_2(0, [JR]::i32($endIndex - 1)))
        } else {
            $pathWithoutName = $path.substring_2(0, $endIndex)
            return [AbPath]::new().jinit_AbPath_2($pathWithoutName, [StringUtil]::getInstance_0().EMPTY_STRING)
        }
        return $null
    }
}


