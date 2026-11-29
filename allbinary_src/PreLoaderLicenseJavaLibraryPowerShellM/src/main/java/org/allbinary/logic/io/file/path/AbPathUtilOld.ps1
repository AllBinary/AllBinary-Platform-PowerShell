# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.path

class AbPathUtilOld : JObject {
    [object] $logUtil = $null
    [object] $abPathData = $null
    [object] $filePathData = $null
    static [object] $instance = $null
    static [object] $MIN = 4

    static AbPathUtilOld() {
        [AbPathUtilOld]::instance = [AbPathUtilOld]::new().jinit_AbPathUtilOld_0()
    }

    [void] initFields_AbPathUtilOld() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abPathData = [AbPathData]::getInstance_0()
        $this.filePathData = [FilePathData]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AbPathUtilOld]::instance
        return $null
    }
    [object] jinit_AbPathUtilOld_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbPathUtilOld()
        return $this
    }
    [object] getExtension_1([object]$abFilePath) {
        return $this.getExtension_1($abFilePath.toString_0())
        return $null
    }
    [object] getExtension_1([object]$abPath) {
        return $this.getExtension_1($abPath.toString_0())
        return $null
    }
    [object] getExtension_1([string]$filePath) {
        if (($filePath.length_0() -lt [AbPathUtilOld]::MIN)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Could not be a file path since its less that 4 characters'))
        }
        $beginIndex = [JR]::i32($filePath.length_0() - [AbPathUtilOld]::MIN)
        $extension = $filePath.substring_1([JR]::i32($beginIndex + 1))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('FileExtension: ' + $extension), $this, 'getExtension()')
        }
        return $extension
        return $null
    }
    [object] getWithoutExtension_1([object]$abFilePath) {
        return $this.getWithoutExtension_1($abFilePath.toString_0())
        return $null
    }
    [object] getWithoutExtension_1([object]$abPath) {
        return $this.getWithoutExtension_1($abPath.toString_0())
        return $null
    }
    [object] getWithoutExtension_1([string]$filePath) {
        if (($filePath.length_0() -lt [AbPathUtilOld]::MIN)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Could not be a file path since its less that 4 characters'))
        }
        $endIndex = [JR]::i32($filePath.length_0() - [AbPathUtilOld]::MIN)
        $pathWithoutExtension = $filePath.substring_2(0, $endIndex)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('FileWithoutExtension: ' + $pathWithoutExtension), $this, 'getWithoutExtension()')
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
        if (($path.charAt_1(0) -eq $this.abPathData.SEPARATORCHAR)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isValidEnd_1($path) {
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($path)) {
            return $false
        }
        if (($path.charAt_1([JR]::i32($path.length_0() - 1)) -eq $this.abPathData.SEPARATORCHAR)) {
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
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($path)) {
            return $this.abPathData.SEPARATOR
        }
        if (($path.indexOf_1("\") -ge 0)) {
            $path = $path.replace_2(92, $this.abPathData.SEPARATORCHAR)
        }
        return $path
        return $null
    }
    [object] getNameFromPath_1($categoryPath) {
        $endIndex = $categoryPath.lastIndexOf_1($this.abPathData.SEPARATOR)
        if (($endIndex -lt 0)) {
            $endIndex = $categoryPath.lastIndexOf_1($this.filePathData.SEPARATORCHAR)
        }
        if (($endIndex -lt 0)) {
            return $categoryPath
        }
        if (($categoryPath.length_0() -eq [JR]::i32($endIndex + 1))) {
            $categoryName = $categoryPath.substring_2(0, $endIndex)
            return $this.getNameFromPath_1($categoryName)
        } else {
            $categoryName = $categoryPath.substring_1([JR]::i32($endIndex + 1))
            return $categoryName
        }
        return $null
    }
    [object] removeNameFromPath_1($categoryPath) {
        $endIndex = $categoryPath.lastIndexOf_1($this.abPathData.SEPARATOR)
        if (($endIndex -lt 0)) {
            $endIndex = $categoryPath.lastIndexOf_1($this.filePathData.SEPARATORCHAR)
        }
        if (($endIndex -lt 0)) {
            return [AbPath]::createAbPath_0()
        }
        if (($categoryPath.length_0() -eq [JR]::i32($endIndex + 1))) {
            return $this.removeNameFromPath_1($categoryPath.substring_2(0, [JR]::i32($endIndex - 1)))
        } else {
            $categoryName = $categoryPath.substring_2(0, $endIndex)
            return [AbPath]::new().jinit_AbPath_2($categoryName, [StringUtil]::getInstance_0().EMPTY_STRING)
        }
        return $null
    }
}


