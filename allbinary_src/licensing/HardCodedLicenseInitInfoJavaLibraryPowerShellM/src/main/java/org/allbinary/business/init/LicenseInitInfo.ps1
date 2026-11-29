# Generated Code Do Not Modify
# package org.allbinary.business.init

class LicenseInitInfo : JObject {
    [object] $id = $null
    [object] $serverList = $null

    [void] initFields_LicenseInitInfo() {
        $this.id = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.serverList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_LicenseInitInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseInitInfo()
        return $this
    }
    [object] getLicenseId_0() {
        return $this.id
        return $null
    }
    [object] getServer_1($index) {
        return $this.serverList.get_1($index)
        return $null
    }
    [object] getNumberOfServers_0() {
        return $this.serverList.size_0()
        return $null
    }
    [void] setLicenseId_1($value) {
        $this.id = $value
    }
    [void] clearServers_0() {
        $this.serverList.clear_0()
    }
    [void] setServer_2($value, $index) {
        $this.serverList.addAt_2($index, $value)
    }
    [void] addServer_1($value) {
        $this.serverList.add_1($value)
    }
    [object] getServerList_0() {
        return $this.serverList
        return $null
    }
    [void] setServerList_1($servers) {
        if (([JR]::eq([DebugFactory]::getInstance_0(), [NoDebug]::getInstance_0()))) {
            $this.serverList = $servers
        }
    }
}


