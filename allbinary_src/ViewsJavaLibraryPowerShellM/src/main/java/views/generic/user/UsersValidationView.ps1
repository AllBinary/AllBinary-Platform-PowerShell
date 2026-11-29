# Generated Code Do Not Modify
# package views.generic.user

class UsersValidationView : UsersView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_UsersValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UsersValidationView_1($transformInfoInterface) {
        $this.jinit_UsersView_1($transformInfoInterface)
        $this.initFields_UsersValidationView()
        $this.userVector = [UserEntityFactory]::getInstance_0().getCustomers_0()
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
            $jcaughtN70911 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70911, [Exception])) {
                $e = $jcaughtN70911
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70911
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            return 'No Users'
        } catch {
            $jcaughtN71211 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71211, [Exception])) {
                $e = $jcaughtN71211
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71211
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


