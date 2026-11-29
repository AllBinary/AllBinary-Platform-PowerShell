# Generated Code Do Not Modify
# package views.admin.user

class UsersValidationView : UsersView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_UsersValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UsersValidationView_1($transformInfoInterface_l) {
        $this.jinit_UsersView_1($transformInfoInterface_l)
        $this.initFields_UsersValidationView()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $role = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1([UserRoleData]::NAME.toString_0())
        $userRole = [UserRoleB]::getRole_1($role)
        $this.userVector = [UserEntityFactory]::getInstance_0().getUsersWithRole_1($userRole)
        return $this
    }
    [object] isValid_0() {
        try {
            if (($this.userVector.size_0() -gt 0)) {
                return $true
            } else {
                return $false
            }
        } catch {
            $jcaughtN71453 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71453, [Exception])) {
                $e = $jcaughtN71453
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71453
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            return 'No Users'
        } catch {
            $jcaughtN71753 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71753, [Exception])) {
                $e = $jcaughtN71753
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71753
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([UsersView]$this).getTransformInfoInterface_0()
        return $null
    }
}


