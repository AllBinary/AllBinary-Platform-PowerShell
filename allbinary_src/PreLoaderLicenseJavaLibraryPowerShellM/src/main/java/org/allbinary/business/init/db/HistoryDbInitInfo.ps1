# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class HistoryDbInitInfo : DbInitInfo {
    static [object] $INITFILE = 'historydbinitdata.dat'

    [void] initFields_HistoryDbInitInfo() {
    }
    [object] jinit_HistoryDbInitInfo_0() {
        $this.jinit_DbInitInfo_2([HistoryDbInitInfo]::INITFILE, $true)
        $this.initFields_HistoryDbInitInfo()
        return $this
    }
    [object] jinit_HistoryDbInitInfo_1($read) {
        $this.jinit_DbInitInfo_2([HistoryDbInitInfo]::INITFILE, $read)
        $this.initFields_HistoryDbInitInfo()
        return $this
    }
}


