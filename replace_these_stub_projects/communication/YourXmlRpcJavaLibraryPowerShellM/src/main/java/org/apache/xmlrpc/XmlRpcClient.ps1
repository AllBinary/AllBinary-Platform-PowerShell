# Generated Code Do Not Modify
# package org.apache.xmlrpc

class XmlRpcClient : JObject {
    static [string] $jinterfaces = ' XmlRpcHandler '
    [object] $url = $null

    [void] initFields_XmlRpcClient() {
    }
    [object] jinit_XmlRpcClient_1($url_l) {
        $this.jinit_JObject_0()
        $this.initFields_XmlRpcClient()
        $this.url = [URL]::new().jinit_URL_1($url_l)
        return $this
    }
    [object] getURL_0() {
        return $this.url
        return $null
    }
    [void] setBasicAuthentication_2($user, $password) {
    }
    [object] execute_2($method, $params) {
        return [NullUtil]::getInstance_0().NULL_OBJECT
        return $null
    }
    [object] executeWithCrypt_3($method, $params, $cryptInterface) {
        return [NullUtil]::getInstance_0().NULL_OBJECT
        return $null
    }
}


