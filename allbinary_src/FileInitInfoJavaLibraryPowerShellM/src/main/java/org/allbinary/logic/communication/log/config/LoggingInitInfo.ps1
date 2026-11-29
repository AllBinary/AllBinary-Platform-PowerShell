# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config

class LoggingInitInfo : JObject {
    static [object] $INITFILENAME = 'logConfig.xml'
    static [object] $PACKAGE = $null
    static [object] $logConfigInfoList = $null
    static [object] $hasRead = $false

    static LoggingInitInfo() {
        [LoggingInitInfo]::PACKAGE = [PATH_GLOBALS]::getInstance_0().INIT_PATH
    }

    [void] initFields_LoggingInitInfo() {
    }
    [object] jinit_LoggingInitInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_LoggingInitInfo()
        return $this
    }
    static [object] getDoc_0() {
        $path = ([URLGLOBALS]::getWebappPath_0() + [LoggingInitInfo]::PACKAGE)
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2($path, [LoggingInitInfo]::INITFILENAME)
        $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
        $document = [DomDocumentHelper]::create_1([AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file))
        return $document
        return $null
    }
    static [void] write_0() {
        try {
            [LoggingInitInfo]::hasRead = $false
        } catch {
            $jcaughtN71319 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71319, [Exception])) {
                $e = $jcaughtN71319
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71319
            }
        }
    }
    static [void] read_0() {
        try {
            $document = [LoggingInitInfo]::getDoc_0()
            $logConfigsNodeList = $document.getElementsByTagName_1([LogConfigsData]::getInstance_0().NAME)
            $logConfigsNode = $logConfigsNodeList.item_1(0)
            $logConfigNodeVector = [DomSearchHelper]::getAllNodes_2([LogConfigData]::getInstance_0().NAME, $logConfigsNode.getChildNodes_0())
            [LoggingInitInfo]::logConfigInfoList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $size = $logConfigNodeVector.size_0()
            $i = 0
            for (; ($i -lt $size); $i++) {
                $node = $logConfigNodeVector.get_1($i)
                $logConfigInfo = [LogConfig]::new().jinit_LogConfig_1($node)
                [LoggingInitInfo]::logConfigInfoList.add_1($logConfigInfo)
            }
        } catch {
            $jcaughtN71450 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71450, [Exception])) {
                $e = $jcaughtN71450
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71450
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
            $jcaughtN72409 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72409, [Exception])) {
                $e = $jcaughtN72409
            return $false
            } else {
                throw $jcaughtN72409
            }
        }
        return $null
    }
    static [void] set_1($logConfigInfoVector) {
        [LoggingInitInfo]::logConfigInfoList = $logConfigInfoVector
    }
    static [object] get_0() {
        [LoggingInitInfo]::updateIfNeeded_0()
        return [LoggingInitInfo]::logConfigInfoList
        return $null
    }
    static [object] getTypeNameList_0() {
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
            $document = [LoggingInitInfo]::getDoc_0()
            return [XmlDocumentHelper]::toString_1($document)
        } catch {
            $jcaughtN73597 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73597, [Exception])) {
                $e = $jcaughtN73597
            return 'Error'
            } else {
                throw $jcaughtN73597
            }
        }
        return $null
    }
}


