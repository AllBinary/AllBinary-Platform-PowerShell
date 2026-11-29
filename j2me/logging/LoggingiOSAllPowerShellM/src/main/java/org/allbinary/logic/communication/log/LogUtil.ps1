# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    [object] $logFormatUtil = $null
    static [object] $instance = $null
    static [object] $LOG_SUCCESS = 'org.allbinary: '

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
        $this.logFormatUtil = [LogFormatUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [LogUtil]::instance
        return $null
    }
    [object] jinit_LogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogUtil()
        return $this
    }
    [void] putL_1($log) {
        $specialMessage = $log.getSpecialMessage_0()
        $anyType = $log.getObject_0()
        $functionName = $log.getFunctionName_0()
        $exception = $log.getThrowable_0()
        $this.put_4($specialMessage, $anyType, $functionName, $exception)
    }
    [void] putF_3($specialMessage, $anyType, $functionName) {
        $className = [CommonStrings]::getInstance_0().EMPTY
        if ((-not [JR]::isNull([JR]::getClass($anyType).getName_0()))) {
            $className = [JString]::newString_1([StringMaker]::new().jinit_StringMaker_0().append_1([JR]::getClass($anyType).getName_0()).append_1([CommonSeps]::getInstance_0().COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($anyType))).toString_0())
        }
        $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
        [JSystem]::out.print_1([LogUtil]::LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
        $className = [JString]::newString_1([StringMaker]::new().jinit_StringMaker_0().append_1($className).append_1([CommonSeps]::getInstance_0().COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($this.anyType))).toString_0())
        $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
        [JSystem]::out.print_1([LogUtil]::LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        $className = [CommonStrings]::getInstance_0().EMPTY
        if ((-not [JR]::isNull([JR]::getClass($anyType).getName_0()))) {
            $className = [JString]::newString_1([StringMaker]::new().jinit_StringMaker_0().append_1([JR]::getClass($anyType).getName_0()).append_1([CommonSeps]::getInstance_0().COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($anyType))).toString_0())
        }
        $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
        [JSystem]::out.print_1([LogUtil]::LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
}


