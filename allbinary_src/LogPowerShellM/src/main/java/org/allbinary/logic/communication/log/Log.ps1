# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class Log : JObject {
    [object] $logFormatUtil = $null
    [object] $specialMessage = $null
    [object] $anyType = $null
    [object] $functionName = $null
    [object] $exception = $null

    [void] initFields_Log() {
        $this.logFormatUtil = [LogFormatUtil]::getInstance_0()
    }
    [object] jinit_Log_4($specialMessage_l, $anyType_l, $functionName_l, $exception_l) {
        $this.jinit_JObject_0()
        $this.initFields_Log()
        $this.specialMessage = $specialMessage_l
        $this.anyType = $anyType_l
        $this.functionName = $functionName_l
        $this.exception = $exception_l
        return $this
    }
    [object] getSpecialMessage_0() {
        return $this.specialMessage
        return $null
    }
    [object] getObject_0() {
        return $this.anyType
        return $null
    }
    [object] getFunctionName_0() {
        return $this.functionName
        return $null
    }
    [object] getThrowable_0() {
        return $this.exception
        return $null
    }
    [object] toString_0() {
        $className = [CommonStrings]::getInstance_0().EMPTY
        $clazz = [JR]::getClass($this.anyType)
        if ((-not [JR]::isNull($clazz.getName_0()))) {
            $className = $clazz.getName_0()
        }
        return $this.logFormatUtil.get_4($className, $this.functionName, $this.specialMessage, $this.exception)
        return $null
    }
}


