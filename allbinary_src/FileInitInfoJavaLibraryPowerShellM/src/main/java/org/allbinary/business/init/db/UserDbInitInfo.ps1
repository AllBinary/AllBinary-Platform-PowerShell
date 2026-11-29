# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class UserDbInitInfo : DbInitInfo {
    static [object] $INITFILE = 'userdbinitdata.dat'

    [void] initFields_UserDbInitInfo() {
    }
    [object] jinit_UserDbInitInfo_0() {
        $this.jinit_DbInitInfo_2([UserDbInitInfo]::INITFILE, $true)
        $this.initFields_UserDbInitInfo()
        return $this
    }
    [object] jinit_UserDbInitInfo_1($read) {
        $this.jinit_DbInitInfo_2([UserDbInitInfo]::INITFILE, $read)
        $this.initFields_UserDbInitInfo()
        return $this
    }
}


