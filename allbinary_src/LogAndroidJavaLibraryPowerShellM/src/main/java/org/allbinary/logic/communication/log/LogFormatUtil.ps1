# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogFormatUtil : JObject {
    [object] $timeStampUtil = $null
    [object] $commonSeps = $null
    [object] $NONE = $null
    [object] $LOG_ERROR = $null
    [object] $EMPTY = $null
    [object] $STACK_TRACE = $null
    [object] $TIME = $null
    [object] $CLASS_NAME = $null
    [object] $FUNCTION_CALL = $null
    [object] $SPECIAL_MESSAGE = $null
    [object] $stringUtil = $null
    [object] $exceptionUtil = $null
    [object] $nullUtil = $null
    static [object] $instance = $null

    static LogFormatUtil() {
        [LogFormatUtil]::instance = [LogFormatUtil]::new().jinit_LogFormatUtil_0()
    }

    [void] initFields_LogFormatUtil() {
        $this.timeStampUtil = [TimeStampUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.NONE = 'None'
        $this.LOG_ERROR = "`nLog-Error: "
        $this.EMPTY = 'Empty'
        $this.STACK_TRACE = "`nStack Trace: "
        $this.TIME = 'Time: '
        $this.CLASS_NAME = $this.commonSeps.SPACE
        $this.FUNCTION_CALL = [CommonLabels]::getInstance_0().COLON_SEP
        $this.SPECIAL_MESSAGE = '> '
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.exceptionUtil = [ExceptionUtil]::getInstance_0()
        $this.nullUtil = [NullUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [LogFormatUtil]::instance
        return $null
    }
    [object] jinit_LogFormatUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogFormatUtil()
        return $this
    }
    [object] get_4($className, $functionName, $specialMessage, $exception) {
        $stringBuffer = $this.getF_2($className, $functionName)
        $stringBuffer.append_1($this.getO_1($exception))
        $stringBuffer.append_1($this.SPECIAL_MESSAGE)
        $stringBuffer.append_1($specialMessage)
        $stringBuffer.append_1($this.commonSeps.NEW_LINE)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getS_3($className, $functionName, $specialMessage) {
        $stringBuffer = $this.getF_2($className, $functionName)
        $stringBuffer.append_1($this.SPECIAL_MESSAGE)
        $stringBuffer.append_1($specialMessage)
        $stringBuffer.append_1($this.commonSeps.NEW_LINE)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getF_2($className, $functionName) {
        if (([JR]::isNull($functionName))) {
            $functionName = $this.NONE
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.TIME)
        $stringBuffer.append_1($this.timeStampUtil.getAsString_0())
        $stringBuffer.append_1($this.CLASS_NAME)
        $stringBuffer.append_1($className)
        $stringBuffer.append_1($this.FUNCTION_CALL)
        $stringBuffer.append_1($functionName)
        return $stringBuffer
        return $null
    }
    [object] getO_1($exception) {
        if ((-not [JR]::eq($exception, $this.nullUtil.NULL_OBJECT))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.LOG_ERROR)
            $exceptionAsString = $exception.toString_0()
            if ((-not [JR]::isNull($exceptionAsString))) {
                $stringBuffer.append_1($exceptionAsString)
            } else {
                $stringBuffer.append_1($this.EMPTY)
            }
            $stringBuffer.append_1($this.STACK_TRACE)
            if ((-not [JR]::eq($exception, $this.nullUtil.NULL_OBJECT))) {
                $stringBuffer.append_1($this.exceptionUtil.getStackTrace_1($exception))
            } else {
                $stringBuffer.append_1($this.stringUtil.NULL_STRING)
            }
            return $stringBuffer.toString_0()
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
}


