# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client

class XmlRpcAbeLicenseRetrievalClient : XmlRpcAbeClient {
    [object] $logUtil = $null

    [void] initFields_XmlRpcAbeLicenseRetrievalClient() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_XmlRpcAbeLicenseRetrievalClient_1($clientInfo_l) {
        $this.jinit_XmlRpcAbeClient_2($clientInfo_l, 'LicServ.getLicense')
        $this.initFields_XmlRpcAbeLicenseRetrievalClient()
        return $this
    }
    [object] get_2($anyType, $cryptInterface) {
        try {
            $server_l = $this.getClientInfo_0().getLicenseServer_1($this.getServer_0())
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.TRYING)
            $stringBuffer.appendint_1($this.getServer_0())
            $stringBuffer.append_1($this.SEP)
            $stringBuffer.append_1($server_l)
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START_LABEL + $stringBuffer.toString_0()), $this, $this.commonStrings.GET)
            $param = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $xmlRpcClient = [XmlRpcClient]::new().jinit_XmlRpcClient_1($server_l)
            $this.setClient_1($xmlRpcClient)
            $xmlRpcClient.setBasicAuthentication_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
            $hashtable = $this.getClientInfo_0().toHashtable_0()
            $this.logUtil.putF_3(([JR]::str($this.CLIENT_INFO) + $hashtable.toString_0()), $this, $this.commonStrings.GET)
            $param.add_1($hashtable)
            $result_l = $xmlRpcClient.executeWithCrypt_3($this.getRemoteMethod_0(), $param, $cryptInterface)
            $this.logUtil.putF_3(([JR]::str($this.RESULT) + $result_l.toString_0()), $this, $this.commonStrings.GET)
            $resultHashtable = $result_l
            if ((-not [AbeClientLicense]::hasRequiredKeys_1($resultHashtable))) {
                $this.logUtil.putF_3($this.INVALID, $this, $this.commonStrings.GET)
                return $this.tryAnother_1($anyType)
            }
            $abeLicenseInterface = [AbeClientLicense]::new().jinit_AbeClientLicense_1($resultHashtable)
            $this.logUtil.putF_3(($this.commonStrings.END + $stringBuffer.toString_0()), $this, $this.commonStrings.GET)
            [XmlRpcAbeClient]::isOnline = $true
            return $abeLicenseInterface
        } catch {
            $jcaughtN70767 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70767, [IOException])) {
                $e = $jcaughtN70767
            $this.logUtil.put_4($this.EXCEPTION_IN_CLIENT, $this, $this.commonStrings.GET, $e)
            $this.logUtil.putF_3(([JR]::str($this.TRYING_OTHER_SERVERS) + [ExceptionUtil]::getInstance_0().getStackTrace_1($e)), $this, $this.commonStrings.GET)
            if ((-not $e.getMessage_0().startsWith_1($this.HOST_NOT_RESOLVED))) {
                return $this.tryAnother_1($anyType)
            } else {
                [XmlRpcAbeClient]::isOnline = $false
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.HOST_NOT_RESOLVED_MSG))
            }
            } elseif ([JR]::instanceOf($jcaughtN70767, [XmlRpcException])) {
                $e = $jcaughtN70767
            $this.logUtil.put_4($this.SERVER_REPORTED_ERROR, $this, $this.commonStrings.GET, $e)
            return $this.tryAnother_1($anyType)
            } elseif ([JR]::instanceOf($jcaughtN70767, [Exception])) {
                $e = $jcaughtN70767
            $this.logUtil.put_4($this.UNKNOWN_ERROR, $this, $this.commonStrings.GET, $e)
            return $this.tryAnother_1($anyType)
            } else {
                throw $jcaughtN70767
            }
        }
        return $null
    }
}


