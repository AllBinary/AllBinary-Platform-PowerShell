# Generated Code Do Not Modify
# package org.allbinary.logic.java.exception

class ExceptionUtil : JObject {
    [object] $PRETEND_EXCEPTION = $null
    [object] $NONE = $null
    static [object] $instance = $null

    static ExceptionUtil() {
        [ExceptionUtil]::instance = [ExceptionUtil]::new().jinit_ExceptionUtil_0()
    }

    [void] initFields_ExceptionUtil() {
        $this.PRETEND_EXCEPTION = [Exception]::new().jinit_Exception_1('Not Really An Exception')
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
        $bs = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
        $e.printStackTrace_0()
        $output = $bs.toString_0()
        if ((-not [JR]::isNull($output))) {
            return [JString]::newString_1($output)
        }
        return $this.NONE
        return $null
    }
}


