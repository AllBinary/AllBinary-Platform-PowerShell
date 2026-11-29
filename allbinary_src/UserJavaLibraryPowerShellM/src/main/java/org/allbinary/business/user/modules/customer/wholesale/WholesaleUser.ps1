# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.wholesale

class WholesaleUser : User {

    [void] initFields_WholesaleUser() {
    }
    [object] jinit_WholesaleUser_0() {
        $this.jinit_User_0()
        $this.initFields_WholesaleUser()
        return $this
    }
    [object] jinit_WholesaleUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_WholesaleUser()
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


