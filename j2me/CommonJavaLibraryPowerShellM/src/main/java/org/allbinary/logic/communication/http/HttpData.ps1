# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

class HttpData : JObject {
    [object] $EQUALS = $null
    [object] $PARAM_SEP = $null
    [object] $URL_PARAM_SEP = $null
    [object] $URL_LABEL = $null
    static [object] $instance = $null

    static HttpData() {
        [HttpData]::instance = [HttpData]::new().jinit_HttpData_0()
    }

    [void] initFields_HttpData() {
        $this.URL_LABEL = 'Url: '
    }
    static [object] getInstance_0() {
        return [HttpData]::instance
        return $null
    }
    [object] jinit_HttpData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HttpData()
        $commonSeps = [CommonSeps]::getInstance_0()
        $this.EQUALS = $commonSeps.EQUALS
        $this.PARAM_SEP = $commonSeps.AMPERSAND
        $this.URL_PARAM_SEP = $commonSeps.QUESTION
        return $this
    }
}


