# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class AbeHttpRequestInfoData : JObject {
    [object] $HTTP_USER_AGENT = $null
    [object] $REMOTE_ADDRESS = $null
    [object] $REMOTE_HOST = $null
    [object] $REMOTE_HOST_BY_ADDRESS = $null
    [object] $REMOTE_PORT = $null
    [object] $REQUEST_FILE_PATH = $null
    static [object] $instance = $null

    static AbeHttpRequestInfoData() {
        [AbeHttpRequestInfoData]::instance = [AbeHttpRequestInfoData]::new().jinit_AbeHttpRequestInfoData_0()
    }

    [void] initFields_AbeHttpRequestInfoData() {
        $this.HTTP_USER_AGENT = 'HTTP_USER_AGENT'
        $this.REMOTE_ADDRESS = 'REMOTE_ADDRESS'
        $this.REMOTE_HOST = 'REMOTE_HOST'
        $this.REMOTE_HOST_BY_ADDRESS = 'REMOTE_HOST_BY_ADDRESS'
        $this.REMOTE_PORT = 'REMOTE_PORT'
        $this.REQUEST_FILE_PATH = 'REQUEST_FILE_PATH'
    }
    static [object] getInstance_0() {
        return [AbeHttpRequestInfoData]::instance
        return $null
    }
    [object] jinit_AbeHttpRequestInfoData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeHttpRequestInfoData()
        return $this
    }
}


