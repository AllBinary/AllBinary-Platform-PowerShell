# Generated Code Do Not Modify
# package org.allbinary.business.error

class ErrorData : JObject {
    [object] $NAME = $null
    [object] $TEXT = $null
    static [object] $instance = $null

    static ErrorData() {
        [ErrorData]::instance = [ErrorData]::new().jinit_ErrorData_0()
    }

    [void] initFields_ErrorData() {
        $this.NAME = 'ERROR_NAME'
        $this.TEXT = 'ERROR_TEXT'
    }
    static [object] getInstance_0() {
        return [ErrorData]::instance
        return $null
    }
    [object] jinit_ErrorData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ErrorData()
        return $this
    }
}


