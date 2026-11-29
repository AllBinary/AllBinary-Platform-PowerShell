# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class DbInitInfo : DbConnectionInfo {

    [void] initFields_DbInitInfo() {
    }
    [object] jinit_DbInitInfo_2($initFileName, $read) {
        $this.jinit_DbConnectionInfo_0()
        $this.initFields_DbInitInfo()
        return $this
    }
    [object] getUrl_0() {
        $url_l = ([DbConnectionInfo]$this).getUrl_0()
        [PreLogUtil]::put_3(('Url: ' + $url_l), $this, 'getUrl')
        return $url_l
        return $null
    }
    [void] write_0() {
    }
    [void] load_0() {
    }
    [void] setHasRead_1($value) {
    }
}


