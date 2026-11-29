# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class AbeHttpRequestInfo : JObject {
    [object] $NAME = $null
    [object] $abeHttpRequestInfoData = $null
    [object] $commonSeps = $null
    [object] $httpUserAgent = $null
    [object] $remoteAddress = $null
    [object] $remoteHost = $null
    [object] $remoteHostByAddr = $null
    [object] $remotePort = $null
    [object] $requestedFilePath = $null

    [void] initFields_AbeHttpRequestInfo() {
        $this.NAME = 'AbeHttpRequestInfo'
        $this.abeHttpRequestInfoData = [AbeHttpRequestInfoData]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
    }
    [object] jinit_AbeHttpRequestInfo_1([object]$hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_AbeHttpRequestInfo()
        $stringUtil = [StringUtil]::getInstance_0()
        $this.httpUserAgent = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.HTTP_USER_AGENT))
        $this.remoteAddress = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.REMOTE_ADDRESS))
        $this.remoteHost = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.REMOTE_HOST))
        $this.remoteHostByAddr = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS))
        $this.remotePort = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.REMOTE_PORT))
        $this.requestedFilePath = $stringUtil.getNonNull_1($hashMap.get_1($this.abeHttpRequestInfoData.REQUEST_FILE_PATH))
        return $this
    }
    [object] jinit_AbeHttpRequestInfo_1([object]$httpServletRequest) {
        $this.jinit_JObject_0()
        $this.initFields_AbeHttpRequestInfo()
        $stringUtil = [StringUtil]::getInstance_0()
        $this.httpUserAgent = $stringUtil.EMPTY_STRING
        $enumuration = $httpServletRequest.getHeaderNames_0()
        while ($enumuration.hasMoreElements_0()) {
            $key = $enumuration.nextElement_0()
            $value = $httpServletRequest.getHeader_1($key)
            if (($key.indexOf_1('user') -ge 0)) {
                $this.httpUserAgent = ((('key: ' + $key) + ' value: ') + $value)
            }
        }
        $this.remoteHostByAddr = $stringUtil.EMPTY_STRING
        $this.remoteAddress = $httpServletRequest.getRemoteAddr_0()
        $this.remoteHost = $httpServletRequest.getRemoteHost_0()
        $this.requestedFilePath = $httpServletRequest.getServletPath_0()
        $this.remotePort = [JInteger]::toString_1($httpServletRequest.getRemotePort_0())
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2($this.abeHttpRequestInfoData.HTTP_USER_AGENT, $this.httpUserAgent)
        $hashMap.put_2($this.abeHttpRequestInfoData.REMOTE_ADDRESS, $this.remoteAddress)
        $hashMap.put_2($this.abeHttpRequestInfoData.REMOTE_HOST, $this.remoteHost)
        $hashMap.put_2($this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, $this.remoteHostByAddr)
        $hashMap.put_2($this.abeHttpRequestInfoData.REMOTE_PORT, $this.remotePort)
        $hashMap.put_2($this.abeHttpRequestInfoData.REQUEST_FILE_PATH, $this.requestedFilePath)
        return $hashMap
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.httpUserAgent)
        $vector.add_1($this.remoteAddress)
        $vector.add_1($this.remoteHost)
        $vector.add_1($this.remoteHostByAddr)
        $vector.add_1($this.remotePort)
        $vector.add_1($this.requestedFilePath)
        return $vector
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1($this.NAME).append_1($this.commonSeps.COLON_SEP).append_1($this.abeHttpRequestInfoData.HTTP_USER_AGENT).append_1($this.commonSeps.COLON_SEP).append_1($this.httpUserAgent).append_1($this.commonSeps.SPACE).append_1($this.abeHttpRequestInfoData.REMOTE_ADDRESS).append_1($this.commonSeps.COLON_SEP).append_1($this.remoteAddress).append_1($this.commonSeps.SPACE).append_1($this.abeHttpRequestInfoData.REMOTE_HOST).append_1($this.commonSeps.COLON_SEP).append_1($this.remoteHost).append_1($this.commonSeps.SPACE).append_1($this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS).append_1($this.commonSeps.COLON_SEP).append_1($this.remoteHostByAddr).append_1($this.commonSeps.SPACE).append_1($this.abeHttpRequestInfoData.REMOTE_PORT).append_1($this.commonSeps.COLON_SEP).append_1($this.remotePort).append_1($this.commonSeps.SPACE).append_1($this.abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1($this.commonSeps.COLON_SEP).append_1($this.requestedFilePath).toString_0()
        return $null
    }
}


