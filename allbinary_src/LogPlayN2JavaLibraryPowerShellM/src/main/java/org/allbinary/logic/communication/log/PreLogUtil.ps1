# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class PreLogUtil : JObject {
    static [object] $LOG_SUCCESS = 'org.allbinary: '

    [void] initFields_PreLogUtil() {
    }
    [object] jinit_PreLogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PreLogUtil()
        return $this
    }
    static [void] put_3($specialMessage, $anyType, $functionName) {
        $className = [PreLogUtil]::getClassName_1($anyType)
        if (([JR]::isNull($className))) {
            $className = [CommonStrings]::getInstance_0().EMPTY
        }
        $className = [StringMaker]::new().jinit_StringMaker_0().append_1($className).append_1([CommonSeps]::getInstance_0().FORWARD_SLASH).append_1([StringUtil]::getInstance_0().toString_1($anyType)).toString_0()
        $message = [LogFormatUtil]::getInstance_0().getS_3($className, $functionName, $specialMessage)
        [PlayN]::getInstance_0().log_0().debug_1(([PreLogUtil]::LOG_SUCCESS + $message))
    }
    static [void] putOE_4($specialMessage, $anyType, $functionName, $exception) {
        $className = [PreLogUtil]::getClassName_1($anyType)
        if (([JR]::isNull($className))) {
            $className = [CommonStrings]::getInstance_0().EMPTY
        }
        $className = [StringMaker]::new().jinit_StringMaker_0().append_1($className).append_1([CommonSeps]::getInstance_0().FORWARD_SLASH).append_1([StringUtil]::getInstance_0().toString_1($anyType)).toString_0()
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [PlayN]::getInstance_0().log_0().error_2(([PreLogUtil]::LOG_SUCCESS + $message), $exception)
    }
    static [void] putS_3($specialMessage, $className, $functionName) {
        $message = [LogFormatUtil]::getInstance_0().getS_3($className, $functionName, $specialMessage)
        [PlayN]::getInstance_0().log_0().debug_1(([PreLogUtil]::LOG_SUCCESS + $message))
    }
    static [void] putSE_4($specialMessage, $className, $functionName, $exception) {
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [PlayN]::getInstance_0().log_0().error_2(([PreLogUtil]::LOG_SUCCESS + $message), $exception)
    }
    static [object] getClassName_1($anyType) {
        throw [JR]::abstractMethod('getClassName')
        return $null
    }
}


