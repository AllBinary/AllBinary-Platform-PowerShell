# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    [object] $logger = $null
    [object] $logFormatUtil = $null
    static [object] $instance = $null

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
        $this.logger = [Logger]::getLogger_1([LogUtil].getName_0())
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
        $this.put_4($specialMessage, $anyType, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
        $this.putS_4($specialMessage, $className, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        try {
            $className = [CommonStrings]::getInstance_0().EMPTY
            $clazz = [JR]::getClass($anyType)
            if ((-not [JR]::isNull($clazz.getName_0()))) {
                $className = $clazz.getName_0()
            }
            $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
            if ((-not [JR]::isNull($exception))) {
                $this.logger.log_3([Level]::SEVERE, $message, $exception)
            } else {
                $this.logger.log_2([Level]::INFO, $message)
            }
        } catch {
            $jcaughtN70059 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70059, [Exception])) {
                $e = $jcaughtN70059
            } else {
                throw $jcaughtN70059
            }
        }
    }
    [void] putS_4($specialMessage, $className, $functionName, $exception) {
        try {
            $message = $this.logFormatUtil.getS_3($className, $functionName, $specialMessage)
            if ((-not [JR]::isNull($exception))) {
                $this.logger.log_3([Level]::SEVERE, $message, $exception)
            } else {
                $this.logger.log_2([Level]::INFO, $message)
            }
        } catch {
            $jcaughtN70628 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70628, [Exception])) {
                $e = $jcaughtN70628
            } else {
                throw $jcaughtN70628
            }
        }
    }
}


