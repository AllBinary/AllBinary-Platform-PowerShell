# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor

class WorkflowEditorWebStoreAdminUser : User {

    [void] initFields_WorkflowEditorWebStoreAdminUser() {
    }
    [object] jinit_WorkflowEditorWebStoreAdminUser_0() {
        $this.jinit_User_0()
        $this.initFields_WorkflowEditorWebStoreAdminUser()
        return $this
    }
    [object] jinit_WorkflowEditorWebStoreAdminUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_WorkflowEditorWebStoreAdminUser()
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


