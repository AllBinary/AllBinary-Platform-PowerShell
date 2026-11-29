# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class XmlRpcRemoteLogClient : XmlRpcAbeClient {
    [object] $noCrypt = $null

    [void] initFields_XmlRpcRemoteLogClient() {
        $this.noCrypt = [NoCrypt]::new().jinit_NoCrypt_0()
    }
    [object] jinit_XmlRpcRemoteLogClient_1($clientInfo_l) {
        $this.jinit_XmlRpcAbeClient_2($clientInfo_l, 'SSLLogServ.logUtil')
        $this.initFields_XmlRpcRemoteLogClient()
        return $this
    }
    [object] get_1($anyType) {
        try {
            $param = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $serverUrl = $this.getClientInfo_0().getLicenseServer_1($this.getServer_0())
            $index = $serverUrl.lastIndexOf_1('/')
            $serverUrl = ($serverUrl.substring_2(0, [JR]::i32($index + 1)) + 'logservssl.php')
            $xmlRpcClient = [XmlRpcClient]::new().jinit_XmlRpcClient_1($serverUrl)
            $this.setClient_1($xmlRpcClient)
            $xmlRpcClient.setBasicAuthentication_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
            $hashtable = $anyType
            $param.add_1($hashtable)
            $result_l = $xmlRpcClient.executeWithCrypt_3($this.getRemoteMethod_0(), $param, $this.noCrypt)
            [JSystem]::out.println_1((([CommonLabels]::getInstance_0().RESULT_ + [CommonSeps]::getInstance_0().NEW_LINE) + $result_l.toString_0()))
            return $result_l
        } catch {
            $jcaughtN70149 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70149, [IOException])) {
                $e = $jcaughtN70149
            [JSystem]::out.println_1('IOException Trying Other Servers')
            if ((-not $e.getMessage_0().startsWith_1($this.HOST_NOT_RESOLVED))) {
                return $this.tryAnother_1($anyType)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.HOST_NOT_RESOLVED_MSG))
            }
            } elseif ([JR]::instanceOf($jcaughtN70149, [XmlRpcException])) {
                $e = $jcaughtN70149
            return $this.tryAnother_1($anyType)
            } elseif ([JR]::instanceOf($jcaughtN70149, [Exception])) {
                $e = $jcaughtN70149
            return $this.tryAnother_1($anyType)
            } else {
                throw $jcaughtN70149
            }
        }
        return $null
    }
}


