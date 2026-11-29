# Generated Code Do Not Modify
# package tags.admin

class UserTag : StoreValidationTransformTag {
    [object] $role = $null

    [void] initFields_UserTag() {
    }
    [object] jinit_UserTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_UserTag()
        return $this
    }
    [void] setRole_1($value) {
        $this.role = $value
        $this.getPropertiesHashMap_0().put_2([UserRoleData]::NAME, $this.role)
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('New User View')
                    $this.setObjectFile_1('views.admin.user.NewUserView')
                } elseif ((($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().INSERT_INTO) -eq 0))) {
                    $this.setName_1('Add Validation User View')
                    $this.setObjectFile_1('views.admin.user.AddValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation User View')
                    $this.setObjectFile_1('views.admin.user.ViewValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Validation User View')
                    $this.setObjectFile_1('views.admin.user.EditValidationUserView')
                } elseif ((($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().UPDATE) -eq 0))) {
                    $this.setName_1('Update Validation User View')
                    $this.setObjectFile_1('views.admin.user.UpdateValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Delete Validation User View')
                    $this.setObjectFile_1('views.admin.user.DeleteValidationUserView')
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
            $jcaughtN68102 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68102, [Exception])) {
                $e = $jcaughtN68102
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([UserTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN68102
            }
        }
        return $null
    }
}


