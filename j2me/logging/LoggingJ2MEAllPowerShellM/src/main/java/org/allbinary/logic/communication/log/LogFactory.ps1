# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogFactory : JObject {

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
    static [object] getInstanceNoF_3($specialMessage, $anyType, $exception) {
        return [Log]::new().jinit_Log_4($specialMessage, $anyType, [StringUtil]::getInstance_0().EMPTY_STRING, $exception)
        return $null
    }
    static [object] getInstance_4($specialMessage, $anyType, $functionName, $exception) {
        return [Log]::new().jinit_Log_4($specialMessage, $anyType, $functionName, $exception)
        return $null
    }
    static [object] getInstanceF_3($specialMessage, $anyType, $functionName) {
        $nullUtil = [NullUtil]::getInstance_0()
        return [Log]::new().jinit_Log_4($specialMessage, $anyType, $functionName, $nullUtil.NULL_OBJECT)
        return $null
    }
}


