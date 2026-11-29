# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    [object] $logFormatUtil = $null
    [object] $LOG_SUCCESS = $null
    static [object] $instance = $null

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
        $this.logFormatUtil = [LogFormatUtil]::getInstance_0()
        $this.LOG_SUCCESS = 'org.allbinary: '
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
        if (([JR]::eq($log, [LogFactory]::LOG))) {
            return
        }
        $exception = $log.getThrowable_0()
        if (([JR]::isNull($exception))) {
            return
        }
        $specialMessage = $log.getSpecialMessage_0()
        $anyType = $log.getObject_0()
        $functionName = $log.getFunctionName_0()
        $this.put_4($specialMessage, $anyType, $functionName, $exception)
    }
    [void] putF_3($specialMessage, $anyType, $functionName) {
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        $className = [CommonStrings]::getInstance_0().EMPTY
        if ((-not [JR]::isNull([JR]::getClass($anyType).getName_0()))) {
            $className = [JString]::newString_1([JR]::getClass($anyType).getName_0())
        }
        $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
        [JSystem]::out.print_1($this.LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
}


