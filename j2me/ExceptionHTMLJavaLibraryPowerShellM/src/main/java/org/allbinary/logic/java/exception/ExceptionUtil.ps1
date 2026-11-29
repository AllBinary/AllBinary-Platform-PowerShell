# Generated Code Do Not Modify
# package org.allbinary.logic.java.exception

class ExceptionUtil : JObject {
    [object] $NONE = $null
    static [object] $instance = $null
    static [object] $PRETEND_EXCEPTION = $null

    static ExceptionUtil() {
        [ExceptionUtil]::instance = [ExceptionUtil]::new().jinit_ExceptionUtil_0()
        [ExceptionUtil]::PRETEND_EXCEPTION = [Exception]::new().jinit_Exception_1('Not Really An Exception')
    }

    [void] initFields_ExceptionUtil() {
        $this.NONE = 'No Stack Trace'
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
        $e.printStackTrace_0()
        return $this.NONE
        return $null
    }
}


