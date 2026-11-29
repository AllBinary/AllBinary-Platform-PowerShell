# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.adjust

class AdjustOrderStoreAdminUser : User {

    [void] initFields_AdjustOrderStoreAdminUser() {
    }
    [object] jinit_AdjustOrderStoreAdminUser_0() {
        $this.jinit_User_0()
        $this.initFields_AdjustOrderStoreAdminUser()
        return $this
    }
    [object] jinit_AdjustOrderStoreAdminUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_AdjustOrderStoreAdminUser()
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


