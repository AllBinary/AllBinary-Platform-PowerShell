# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypes : JObject {
    static [object] $JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function'
    static [object] $LOGGING = $null

    static LogConfigTypes() {
        [LogConfigTypes]::LOGGING = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        [LogConfigTypes]::init_0()
    }

    [void] initFields_LogConfigTypes() {
    }
    
    [object] jinit_LogConfigTypes_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigTypes()
        return $this
    }
    static [void] init_0() {
        try {
            [PreLogUtil]::put_3('Initialize LogconfigTypes', 'LogConfigTypes', 'init()')
            [LogConfigTypeFactory]::getInstance_0()
            $loggingInitInfo = [LoggingInitInfo]::new().jinit_LoggingInitInfo_0()
            $logConfigTypeVector = $loggingInitInfo.getTypeList_0()
            [PreLogUtil]::put_3(('Number Of Log Configs: ' + [JR]::str($loggingInitInfo.getNumberOfLogConfigs_0())), 'LogConfigTypes', 'init()')
            [PreLogUtil]::put_3(('Number Of Log Config Type Names: ' + [JR]::str($logConfigTypeVector.size_0())), 'LogConfigTypes', 'init()')
            [LogConfigTypes]::LOGGING.addAllList_1($logConfigTypeVector)
            [LogConfigTypes]::LOGGING.add_1([LogConfigTypeFactory]::getInstance_0().NETBEANS_MODULE)
        } catch {
            $jcaughtN68328 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68328, [Exception])) {
                $e = $jcaughtN68328
            [PreLogUtil]::putSE_4('Unable to initialize LogConfigTypes', 'LogConfigTypes', 'init()', $e)
            } else {
                throw $jcaughtN68328
            }
        }
    }
    static [object] getInstance_1($node) {
        $nameValueNode = [DomSearchHelper]::getNode_2([LogConfigTypeData]::getInstance_0().NAME, $node.getChildNodes_0())
        $name = [DomNodeHelper]::getTextNodeValue_1($nameValueNode)
        $descriptionValueNode = [DomSearchHelper]::getNodeNoThrow_2([LogConfigTypeData]::getInstance_0().DESCRIPTION, $node.getChildNodes_0())
        if ((-not [JR]::isNull($descriptionValueNode))) {
            $description = [DomNodeHelper]::getTextNodeValue_1($descriptionValueNode)
        }
        $availableLogConfigTypes = [LogConfigType]::availableLogConfigTypes
        $size = $availableLogConfigTypes.size_0()
        $logConfigType = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $logConfigType = $availableLogConfigTypes.get_1($index)
            if (($logConfigType.getName_0().compareTo_1($name) -eq 0)) {
                return $logConfigType
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such LogConfigType: ' + $name)))
        return $null
    }
}


