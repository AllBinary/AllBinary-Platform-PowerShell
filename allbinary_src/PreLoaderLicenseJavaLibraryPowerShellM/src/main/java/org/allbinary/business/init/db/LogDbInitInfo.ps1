# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class LogDbInitInfo : DbInitInfo {
    static [object] $INITFILE = 'logdbinitdata.dat'

    [void] initFields_LogDbInitInfo() {
    }
    [object] jinit_LogDbInitInfo_0() {
        $this.jinit_DbInitInfo_2([LogDbInitInfo]::INITFILE, $true)
        $this.initFields_LogDbInitInfo()
        return $this
    }
    [object] jinit_LogDbInitInfo_1($read) {
        $this.jinit_DbInitInfo_2([LogDbInitInfo]::INITFILE, $read)
        $this.initFields_LogDbInitInfo()
        return $this
    }
}


