# Generated Code Do Not Modify
# package tags.generic.user

class UsersTag : StoreValidationTransformTag {
    [object] $role = $null

    [void] initFields_UsersTag() {
    }
    [object] jinit_UsersTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_UsersTag()
        return $this
    }
    [void] setRole_1($value) {
        $this.role = $value
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Generic Users View')
            $this.setObjectFile_1('views.generic.user.UsersValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                $this.getPropertiesHashMap_0().put_2([UserRoleData]::NAME, $this.role)
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67542 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67542, [Exception])) {
                $e = $jcaughtN67542
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([UsersTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67542
            }
        }
        return $null
    }
}


