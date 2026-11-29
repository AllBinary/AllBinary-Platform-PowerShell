# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class InventoryDbInitInfo : DbInitInfo {
    static [object] $INITFILE = 'inventorydbinitdata.dat'

    [void] initFields_InventoryDbInitInfo() {
    }
    [object] jinit_InventoryDbInitInfo_0() {
        $this.jinit_DbInitInfo_2([InventoryDbInitInfo]::INITFILE, $true)
        $this.initFields_InventoryDbInitInfo()
        return $this
    }
    [object] jinit_InventoryDbInitInfo_1($read) {
        $this.jinit_DbInitInfo_2([InventoryDbInitInfo]::INITFILE, $read)
        $this.initFields_InventoryDbInitInfo()
        return $this
    }
}


