# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    [object] $commonSeps = $null
    [object] $logFormatUtil = $null
    [object] $LABEL = $null
    static [object] $instance = $null

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.logFormatUtil = [LogFormatUtil]::getInstance_0()
        $this.LABEL = 'org.allbinary'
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
        $this.put_4($specialMessage, $anyType, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    [void] putFS_3($specialMessage, $string, $functionName) {
        $this.putS_4($specialMessage, $string, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        $className = $this.LABEL
        $className = [JString]::newString_1([StringMaker]::new().jinit_StringMaker_0().append_1([JR]::getClass($anyType).getName_0()).append_1($this.commonSeps.COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($anyType))).toString_0())
        $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
        [android]::util.Log.i_2($this.LABEL, $message)
    }
    [void] putS_4($specialMessage, $string, $functionName, $exception) {
        $className = $this.LABEL
        $className = [JString]::newString_1([StringMaker]::new().jinit_StringMaker_0().append_1($string).append_1($this.commonSeps.COLON).append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($string))).toString_0())
        $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
        [android]::util.Log.i_2($this.LABEL, $message)
    }
}


