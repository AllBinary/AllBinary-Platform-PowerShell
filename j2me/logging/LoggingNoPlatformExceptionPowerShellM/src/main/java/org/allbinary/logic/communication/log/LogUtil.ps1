# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    static [object] $instance = $null

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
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
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] putF_3($specialMessage, $anyType, $functionName) {
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


