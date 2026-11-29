# Generated Code Do Not Modify
# package tags.admin

class WorkFlowsTag : StoreValidationTransformTag {

    [void] initFields_WorkFlowsTag() {
    }
    [object] jinit_WorkFlowsTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_WorkFlowsTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('New WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.NewView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Add Validation WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.AddValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.WorkflowsValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Validation WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.EditValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                    $this.setName_1('Update Validation WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.UpdateValidationView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Delete Validation WorkFlow View')
                    $this.setObjectFile_1('views.admin.workflow.DeleteValidationView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::BACKUP) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::RESTORE) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DROP) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.CREATE) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67372 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67372, [Exception])) {
                $e = $jcaughtN67372
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([WorkFlowsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67372
            }
        }
        return $null
    }
}


