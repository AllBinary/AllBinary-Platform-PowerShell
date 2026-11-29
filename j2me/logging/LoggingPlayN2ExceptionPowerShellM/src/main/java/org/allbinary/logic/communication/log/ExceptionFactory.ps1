# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class ExceptionFactory : JObject {

    [void] initFields_ExceptionFactory() {
    }

    [object] jinit_ExceptionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ExceptionFactory()
        return $this
    }
    static [object] createThrowable_1($message) {
        return [Throwable]::new().jinit_Throwable_1($message)
        return $null
    }
}


