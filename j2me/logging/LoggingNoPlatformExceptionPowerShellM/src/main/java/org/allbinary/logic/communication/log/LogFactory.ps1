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
    static [object] getInstance_4($specialMessage, $anyType, $functionName, $exception) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    static [object] getInstanceF_3($specialMessage, $anyType, $functionName) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


