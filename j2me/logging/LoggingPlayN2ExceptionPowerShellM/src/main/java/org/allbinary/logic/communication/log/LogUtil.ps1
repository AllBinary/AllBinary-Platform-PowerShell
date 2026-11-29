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
        if (([JR]::isNull($log))) {
            return
        }
        $specialMessage = $log.getSpecialMessage_0()
        $anyType = $log.getObject_0()
        $functionName = $log.getFunctionName_0()
        $exception = $log.getThrowable_0()
        $this.put_4($specialMessage, $anyType, $functionName, $exception)
    }
    [void] putF_3($specialMessage, $anyType, $functionName) {
        $className = [PreLogUtil]::getClassName_1($anyType)
        if (([JR]::isNull($className))) {
            $className = [CommonStrings]::getInstance_0().EMPTY
        }
        $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
        $playN = [PlayN]::getInstance_0()
        $playN.log_0().debug_1(($this.LOG_SUCCESS + $message))
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
        $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
        $playN = [PlayN]::getInstance_0()
        $playN.log_0().debug_1(($this.LOG_SUCCESS + $message))
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        $className = [PreLogUtil]::getClassName_1($anyType)
        if (([JR]::isNull($className))) {
            $className = [CommonStrings]::getInstance_0().EMPTY
        }
        $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
        $playN = [PlayN]::getInstance_0()
        if ((-not [JR]::isNull($exception))) {
            $playN.log_0().error_2(($this.LOG_SUCCESS + $message), $exception)
        } else {
            $playN.log_0().debug_1(($this.LOG_SUCCESS + $message))
        }
    }
}


