# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class StaticPagesDbInitInfo : DbInitInfo {
    static [object] $INITFILE = 'staticpagesbinitdata.dat'

    [void] initFields_StaticPagesDbInitInfo() {
    }
    [object] jinit_StaticPagesDbInitInfo_0() {
        $this.jinit_DbInitInfo_2([StaticPagesDbInitInfo]::INITFILE, $true)
        $this.initFields_StaticPagesDbInitInfo()
        return $this
    }
    [object] jinit_StaticPagesDbInitInfo_1($read) {
        $this.jinit_DbInitInfo_2([StaticPagesDbInitInfo]::INITFILE, $read)
        $this.initFields_StaticPagesDbInitInfo()
        return $this
    }
}


