# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class AbPath : JObject {
    [object] $commonSeps = $null
    [object] $abPathData = $null
    [object] $abPathUtil = $null
    [object] $EMPTY_STRING = $null
    [object] $schema = $null
    [object] $path = $null
    [object] $nameP = $null
    [object] $hasSchemaP = $false
    [object] $numberOfSeps = 0
    static [object] $NETWORK_SEP = ':/'

    [void] initFields_AbPath() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.abPathData = [AbPathData]::getInstance_0()
        $this.abPathUtil = [PathUtil]::getInstance_0()
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.schema = $this.EMPTY_STRING
        $this.path = $this.EMPTY_STRING
        $this.nameP = $this.EMPTY_STRING
        $this.hasSchemaP = $false
        $this.numberOfSeps = 0
    }
    static [object] createAbPath_0() {
        try {
            $EMPTY_STRING_l = [StringUtil]::getInstance_0().EMPTY_STRING
            return [AbPath]::new().jinit_AbPath_2($EMPTY_STRING_l, $EMPTY_STRING_l)
        } catch {
            $jcaughtN66654 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66654, [Exception])) {
                $ex = $jcaughtN66654
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN66654
            }
        }
        return $null
    }
    [object] jinit_AbPath_2($aPath, $name) {
        $this.jinit_JObject_0()
        $this.initFields_AbPath()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isEmpty_1($aPath))) {
            $this.schema = $this.getSchema_1($aPath)
            $this.nameP = $name
            $this.path = $this.abPathUtil.adjustEnd_1($this.abPathUtil.adjust_1($this.getPathFromPath_1($aPath)))
        } else {
            $this.init_0()
            if ((-not $stringValidationUtil.isEmpty_1($name))) {
                $this.nameP = $name
            }
        }
        return $this
    }
    [void] init_0() {
        $this.schema = $this.EMPTY_STRING
        $this.setPath_1($this.abPathData.SEPARATOR)
        $this.nameP = $this.EMPTY_STRING
    }
    [object] getSchema_1($aPath) {
        $beginIndex = $aPath.indexOf_1($this.commonSeps.COLON)
        if (($beginIndex -ge 0)) {
            $this.hasSchemaP = $true
            return $aPath.substring_2(0, $beginIndex)
        }
        $this.hasSchemaP = $false
        return $this.EMPTY_STRING
        return $null
    }
    [object] hasSchema_0() {
        return $this.hasSchemaP
        return $null
    }
    [object] getPathFromPath_1($aPath) {
        $filePathData = [FilePathData]::getInstance_0()
        $tempPath = $aPath
        if ((-not $this.hasSchema_0())) {
            $tempPath = $this.abPathUtil.adjustStart_1($tempPath)
        } else {
            $beginIndex = $tempPath.indexOf_1($this.commonSeps.COLON)
            if (($beginIndex -ge 0)) {
                $beginIndex++
                while ((([JR]::eq($tempPath.charAt_1($beginIndex), $this.abPathData.SEPARATORCHAR)) -or ([JR]::eq($tempPath.charAt_1($beginIndex), $filePathData.SEPARATORCHAR)))) {
                    $beginIndex++
                    $this.numberOfSeps++
                    if (($this.numberOfSeps -gt 2)) {
                        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should Not Have More Than Two Seps'))
                    }
                }
                $tempPath = $tempPath.substring_2($beginIndex, $tempPath.length_0())
            }
        }
        return $tempPath
        return $null
    }
    [void] setName_1($name) {
        $this.nameP = $name
    }
    [object] getName_0() {
        return $this.nameP
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ($this.hasSchema_0()) {
            $stringBuffer.append_1($this.schema)
            $stringBuffer.append_1([AbPath]::NETWORK_SEP)
        }
        $stringBuffer.append_1($this.getPath_0())
        $stringBuffer.append_1($this.nameP)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] toFileSystemString_0() {
        if ($this.hasSchema_0()) {
            $filePathData = [FilePathData]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.schema)
            $stringBuffer.append_1($this.commonSeps.COLON)
            $stringBuffer.append_1($filePathData.PATH_START)
            $stringBuffer.append_1([FilePathUtil]::adjust_1($this.getPath_0()))
            $stringBuffer.append_1($this.nameP)
            return $stringBuffer.toString_0()
        } else {
            return ([FilePathUtil]::adjust_1($this.getPath_0()) + $this.nameP)
        }
        return $null
    }
    [object] getPath_0() {
        return $this.path
        return $null
    }
    [void] setPath_1($path_l) {
        $this.path = $path_l
    }
}


