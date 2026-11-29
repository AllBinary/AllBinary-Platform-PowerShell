# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.view.editor

class ViewEditorWebStoreAdminUser : User {

    [void] initFields_ViewEditorWebStoreAdminUser() {
    }
    [object] jinit_ViewEditorWebStoreAdminUser_0() {
        $this.jinit_User_0()
        $this.initFields_ViewEditorWebStoreAdminUser()
        return $this
    }
    [object] jinit_ViewEditorWebStoreAdminUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_ViewEditorWebStoreAdminUser()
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


