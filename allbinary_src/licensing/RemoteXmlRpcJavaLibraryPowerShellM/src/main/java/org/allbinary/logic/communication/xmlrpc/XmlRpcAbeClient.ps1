# Generated Code Do Not Modify
# package org.allbinary.logic.communication.xmlrpc

class XmlRpcAbeClient : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $remoteMethod = $null
    [object] $clientInfo = $null
    [object] $client = $null
    [object] $server = 0
    [object] $start = 0
    [object] $maxServers = 0
    [object] $isDone = $false
    [object] $START_SERVER = $null
    [object] $TRYING = $null
    [object] $SEP = $null
    [object] $CLIENT_INFO = $null
    [object] $RESULT = $null
    [object] $INVALID = $null
    [object] $EXCEPTION_IN_CLIENT = $null
    [object] $SERVER_REPORTED_ERROR = $null
    [object] $UNKNOWN_ERROR = $null
    [object] $TRYING_OTHER_SERVERS = $null
    [object] $HOST_NOT_RESOLVED_MSG = $null
    [object] $HOST_NOT_RESOLVED = $null
    [object] $myRandomFactory = $null
    static [object] $isOnline = $true

    [void] initFields_XmlRpcAbeClient() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.client = [NullXmlRpcHandler]::NULL_XML_RPC_HANDLER
        $this.START_SERVER = 'Start With Server #'
        $this.TRYING = 'Trying Server #'
        $this.SEP = [CommonLabels]::getInstance_0().COLON_SEP
        $this.CLIENT_INFO = "Client Info: `n"
        $this.RESULT = ([CommonLabels]::getInstance_0().RESULT_ + [CommonSeps]::getInstance_0().NEW_LINE)
        $this.INVALID = 'License data is Invalid Trying Other Servers'
        $this.EXCEPTION_IN_CLIENT = 'Exception in client'
        $this.SERVER_REPORTED_ERROR = 'Server reported error'
        $this.UNKNOWN_ERROR = 'Unknown License Retrieval Failure'
        $this.TRYING_OTHER_SERVERS = 'IOException Trying Other Servers'
        $this.HOST_NOT_RESOLVED_MSG = 'Not Trying Again Since Host Unresolved'
        $this.HOST_NOT_RESOLVED = 'Host is unresolved'
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
    }
    [object] jinit_XmlRpcAbeClient_2($clientInfo_l, $remoteMethod_l) {
        $this.jinit_JObject_0()
        $this.initFields_XmlRpcAbeClient()
        $this.remoteMethod = $remoteMethod_l
        $this.clientInfo = $clientInfo_l
        if (($clientInfo_l.getNumberOfLicenseServers_0() -gt 1)) {
            $this.maxServers = [JR]::i32($clientInfo_l.getNumberOfLicenseServers_0() - 2)
            $this.start = [JR]::i32($this.myRandomFactory.getAbsoluteNextInt_1($this.maxServers) + 1)
        } elseif (($clientInfo_l.getNumberOfLicenseServers_0() -eq 1)) {
            $this.maxServers = 0
            $this.start = 0
        }
        $this.isDone = $false
        $this.server = $this.start
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.START_SERVER)
        $stringBuffer.appendint_1($this.getServer_0())
        $stringBuffer.append_1($this.SEP)
        $stringBuffer.append_1($clientInfo_l.getLicenseServer_1($this.getServer_0()))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] get_1($anyType) {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
        return [NullUtil]::getInstance_0().NULL_OBJECT
        return $null
    }
    [object] tryAnother_1($anyType) {
        if (($this.getServer_0() -lt $this.getMaxServers_0())) {
            $this.setServer_1([JR]::i32($this.getServer_0() + 1))
        } else {
            $this.setServer_1(0)
        }
        if ((($this.getServer_0() -ne $this.getStart_0()) -and (-not $this.isIsDone_0()))) {
            return $this.get_1($anyType)
        } else {
            $this.setIsDone_1($true)
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Tried All Servers But Still Failed'))
        return $null
    }
    [object] getClientInfo_0() {
        return $this.clientInfo
        return $null
    }
    [object] getClient_0() {
        return $this.client
        return $null
    }
    [void] setClient_1($client_l) {
        $this.client = $client_l
    }
    [object] getServer_0() {
        return $this.server
        return $null
    }
    [void] setServer_1($server_l) {
        $this.server = $server_l
    }
    [object] getStart_0() {
        return $this.start
        return $null
    }
    [void] setStart_1($start_l) {
        $this.start = $start_l
    }
    [object] getMaxServers_0() {
        return $this.maxServers
        return $null
    }
    [void] setMaxServers_1($maxServers_l) {
        $this.maxServers = $maxServers_l
    }
    [object] isIsDone_0() {
        return $this.isDone
        return $null
    }
    [void] setIsDone_1($isDone_l) {
        $this.isDone = $isDone_l
    }
    [object] getRemoteMethod_0() {
        return $this.remoteMethod
        return $null
    }
}


