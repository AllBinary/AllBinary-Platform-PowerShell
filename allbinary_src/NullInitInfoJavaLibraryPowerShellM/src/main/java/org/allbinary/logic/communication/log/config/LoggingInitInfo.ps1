# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config

class LoggingInitInfo : JObject {
    static [object] $logConfigInfoList = $null
    static [object] $hasRead = $false

    [void] initFields_LoggingInitInfo() {
    }
    [object] jinit_LoggingInitInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_LoggingInitInfo()
        return $this
    }
    static [void] write_0() {
        try {
            [LoggingInitInfo]::hasRead = $false
        } catch {
            $jcaughtN66832 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66832, [Exception])) {
                $e = $jcaughtN66832
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN66832
            }
        }
    }
    static [void] read_0() {
        try {
        } catch {
            $jcaughtN66967 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66967, [Exception])) {
                $e = $jcaughtN66967
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN66967
            }
        }
    }
    static [void] setHasRead_1($value) {
        [LoggingInitInfo]::hasRead = $value
    }
    static [void] updateIfNeeded_0() {
        if ((-not [LoggingInitInfo]::hasRead)) {
            [LoggingInitInfo]::read_0()
            [LoggingInitInfo]::hasRead = $true
            if (([JR]::isNull([LoggingInitInfo]::logConfigInfoList))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Read Failed'))
            }
        }
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN67326 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67326, [Exception])) {
                $e = $jcaughtN67326
            return $false
            } else {
                throw $jcaughtN67326
            }
        }
        return $null
    }
    static [void] set_1($logConfigInfoList_l) {
        [LoggingInitInfo]::logConfigInfoList = $logConfigInfoList_l
    }
    static [object] get_0() {
        [LoggingInitInfo]::updateIfNeeded_0()
        return [LoggingInitInfo]::logConfigInfoList
        return $null
    }
    static [object] getTypeList_0() {
        [LoggingInitInfo]::updateIfNeeded_0()
        $allLogTypeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = [LoggingInitInfo]::logConfigInfoList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $logConfigInfo = [LoggingInitInfo]::logConfigInfoList.objectArray[$index]
            $logTypeVector = $logConfigInfo.getTypeVector_0()
            if ($logConfigInfo.isEnabled_0()) {
                $allLogTypeVector.addAllList_1($logTypeVector)
            }
        }
        return $allLogTypeVector
        return $null
    }
    [object] getNumberOfLogConfigs_0() {
        return [LoggingInitInfo]::logConfigInfoList.size_0()
        return $null
    }
    [object] toString_0() {
        try {
            return $null
        } catch {
            $jcaughtN68091 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68091, [Exception])) {
                $e = $jcaughtN68091
            return 'Error'
            } else {
                throw $jcaughtN68091
            }
        }
        return $null
    }
}


