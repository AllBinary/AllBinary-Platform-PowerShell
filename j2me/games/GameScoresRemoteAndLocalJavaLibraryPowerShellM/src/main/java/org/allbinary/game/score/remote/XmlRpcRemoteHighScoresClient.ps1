# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class XmlRpcRemoteHighScoresClient : XmlRpcAbeClient {
    [object] $logUtil = $null
    [object] $page = $null

    [void] initFields_XmlRpcRemoteHighScoresClient() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_XmlRpcRemoteHighScoresClient_3($clientInfo_l, $page_l, $remoteMethod_l) {
        $this.jinit_XmlRpcAbeClient_2($clientInfo_l, $remoteMethod_l)
        $this.initFields_XmlRpcRemoteHighScoresClient()
        $this.page = $page_l
        $this.setServer_1(0)
        return $this
    }
    [object] get_2($anyType, $cryptInterface) {
        try {
            $param = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $serverUrl = $this.getClientInfo_0().getLicenseServer_1($this.getServer_0())
            $index = $serverUrl.lastIndexOf_1(47)
            $serverUrl = ($serverUrl.substring_2(0, [JR]::i32($index + 1)) + $this.page)
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.TRYING)
            $stringBuffer.appendint_1($this.getServer_0())
            $stringBuffer.append_1($this.SEP)
            $stringBuffer.append_1($serverUrl)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.GET)
            $xmlRpcClient = [XmlRpcClient]::new().jinit_XmlRpcClient_1($serverUrl)
            $this.setClient_1($xmlRpcClient)
            $xmlRpcClient.setBasicAuthentication_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
            $hashtable = $anyType
            $this.logUtil.putF_3(([JR]::str($this.CLIENT_INFO) + $hashtable.toString_0()), $this, $this.commonStrings.GET)
            $param.add_1($hashtable)
            $result_l = $xmlRpcClient.executeWithCrypt_3($this.getRemoteMethod_0(), $param, $cryptInterface)
            $this.logUtil.putF_3(([JR]::str($this.RESULT) + $result_l.toString_0()), $this, $this.commonStrings.GET)
            [XmlRpcAbeClient]::isOnline = $true
            return $result_l
        } catch {
            $jcaughtN70505 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70505, [IOException])) {
                $e = $jcaughtN70505
            $this.logUtil.put_4(([JR]::str($this.TRYING_OTHER_SERVERS) + [ExceptionUtil]::getInstance_0().getStackTrace_1($e)), $this, $this.commonStrings.GET, $e)
            if ((-not $e.getMessage_0().startsWith_1($this.HOST_NOT_RESOLVED))) {
                return $this.tryAnother_1($anyType)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.HOST_NOT_RESOLVED_MSG))
            }
            } elseif ([JR]::instanceOf($jcaughtN70505, [XmlRpcException])) {
                $e = $jcaughtN70505
            $this.logUtil.put_4($this.SERVER_REPORTED_ERROR, $this, $this.commonStrings.GET, $e)
            return $this.tryAnother_1($anyType)
            } elseif ([JR]::instanceOf($jcaughtN70505, [Exception])) {
                $e = $jcaughtN70505
            $this.logUtil.put_4($this.UNKNOWN_ERROR, $this, $this.commonStrings.GET, $e)
            return $this.tryAnother_1($anyType)
            } else {
                throw $jcaughtN70505
            }
        }
        return $null
    }
}


