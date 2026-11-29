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
    [void] init_0() {
        [PreLogUtil]::put_3('Loggin Initialized', $this, 'init()')
    }
    [void] putL_1($log) {
        $exception = $log.getThrowable_0()
        try {
            if ((-not [JR]::isNull($exception))) {
                $specialMessage = $log.getSpecialMessage_0()
                $anyType = $log.getObject_0()
                $functionName = $log.getFunctionName_0()
                $className = [CommonStrings]::getInstance_0().EMPTY
                $clazz = [JR]::getClass($anyType)
                if ((-not [JR]::isNull($clazz.getName_0()))) {
                    $className = $clazz.getName_0()
                }
                $message = $this.logFormatUtil.get_4($className, $functionName, $specialMessage, $exception)
                $this.logger.log_2([Level]::INFO, $message)
            }
        } catch {
            $jcaughtN69579 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69579, [Exception])) {
                $e = $jcaughtN69579
            } else {
                throw $jcaughtN69579
            }
        }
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
            $jcaughtN70126 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70126, [Exception])) {
                $e = $jcaughtN70126
            } else {
                throw $jcaughtN70126
            }
        }
    }
}


