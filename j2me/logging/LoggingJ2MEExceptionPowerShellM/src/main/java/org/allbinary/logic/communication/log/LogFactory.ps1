# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogFactory : JObject {
    static [object] $LOG = $null

    static LogFactory() {
        [LogFactory]::LOG = [Log]::new().jinit_Log_4([StringUtil]::getInstance_0().EMPTY_STRING, [NullUtil]::getInstance_0().NULL_OBJECT, [StringUtil]::getInstance_0().EMPTY_STRING, [NullUtil]::getInstance_0().NULL_OBJECT)
    }

    [void] initFields_LogFactory() {
    }

    [object] jinit_LogFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogFactory()
        return $this
    }
    static [object] getInstanceD_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $nullUtil = [NullUtil]::getInstance_0()
        return [Log]::new().jinit_Log_4($stringUtil.EMPTY_STRING, $nullUtil.NULL_OBJECT, $stringUtil.EMPTY_STRING, $nullUtil.NULL_OBJECT)
        return $null
    }
    static [object] getInstance_4($specialMessage, $anyType, $functionName, $exception) {
        return [Log]::new().jinit_Log_4($specialMessage, $anyType, $functionName, $exception)
        return $null
    }
    static [object] getInstanceF_3($specialMessage, $anyType, $functionName) {
        return [LogFactory]::LOG
        return $null
    }
}


