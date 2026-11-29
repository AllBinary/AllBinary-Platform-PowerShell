# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.ship

class ShipOrderStoreAdminUser : User {

    [void] initFields_ShipOrderStoreAdminUser() {
    }
    [object] jinit_ShipOrderStoreAdminUser_0() {
        $this.jinit_User_0()
        $this.initFields_ShipOrderStoreAdminUser()
        return $this
    }
    [object] jinit_ShipOrderStoreAdminUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_ShipOrderStoreAdminUser()
        return $this
    }
    [void] validateSession_1($weblisketSession) {
        ([User]$this).validateSession_1($weblisketSession)
        $this.updateSession_1($weblisketSession)
    }
    [void] updateSession_1($weblisketSession) {
        $weblisketSession.setStoreName_1($this.getPermissions_0())
    }
}


