# Generated Code Do Not Modify
# package org.allbinary.logic.java.exception

class ExceptionUtil : JObject {
    [object] $PRETEND_EXCEPTION = $null
    static [object] $instance = $null

    static ExceptionUtil() {
        [ExceptionUtil]::instance = [ExceptionUtil]::new().jinit_ExceptionUtil_0()
    }

    [void] initFields_ExceptionUtil() {
        $this.PRETEND_EXCEPTION = [Exception]::new().jinit_Exception_1('Not Really An Exception')
    }
    static [object] getInstance_0() {
        return [ExceptionUtil]::instance
        return $null
    }
    [object] jinit_ExceptionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ExceptionUtil()
        return $this
    }
    [object] getStackTrace_1($e) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


