# Generated Code Do Not Modify
# package tags.generic.user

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
                if (($this.getCommand_0().compareTo_1(([GLOBALS2]::EDIT + [GLOBALS2]::EDIT)) -eq 0)) {
                    $this.setName_1('Edit Session Validation User View - i.e. User Profile Edit')
                    $this.setObjectFile_1('views.generic.user.EditValidationView')
                }
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::NEW) -eq 0)) {
                    $this.setName_1('New User View')
                    $this.setObjectFile_1('views.generic.user.NewUserView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Add Validation User View')
                    $this.setObjectFile_1('views.generic.user.AddValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation User View')
                    $this.setObjectFile_1('views.generic.user.ViewValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Validation User View')
                    $this.setObjectFile_1('views.generic.user.EditValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                    $this.setName_1('Update Validation User View')
                    $this.setObjectFile_1('views.generic.user.UpdateValidationUserView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Delete Validation User View')
                    $this.setObjectFile_1('views.generic.user.DeleteValidationUserView')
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
            $jcaughtN67878 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67878, [Exception])) {
                $e = $jcaughtN67878
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([UserTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67878
            }
        }
        return $null
    }
}


