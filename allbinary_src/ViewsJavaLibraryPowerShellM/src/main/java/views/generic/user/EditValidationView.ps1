# Generated Code Do Not Modify
# package views.generic.user

class EditValidationView : UserView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditValidationView_1($transformInfoInterface_l) {
        $this.jinit_UserView_1($transformInfoInterface_l)
        $this.initFields_EditValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.getWeblisketSession_0().getUserName_0()), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Failed to validate username', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            $this.user = [UserEntityFactory]::getInstance_0().getUser_1($this.getWeblisketSession_0().getUserName_0())
            if (([JR]::isNull($this.user))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User does not exist', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if (([JR]::eq($this.user.isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User exists but is invalid - Probably manually modified', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            return $true
        } catch {
            $jcaughtN72135 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72135, [Exception])) {
                $e = $jcaughtN72135
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN72135
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.getWeblisketSession_0().getUserName_0()), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Failed to validate username', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('Session User Name is not valid - Your session data has been logged!')
            }
            if (([JR]::isNull($this.user))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User does not exist', $this, $this.commonStrings.IS_VALID)
                }
                $stringBuffer.append_1('User profile does not exist - Your session data has been logged!')
            }
            if (([JR]::eq($this.user.isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User exists but is invalid - Probably manually modified', $this, $this.commonStrings.IS_VALID)
                }
                $stringBuffer.append_1($this.user.validationInfo_0())
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72996 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72996, [Exception])) {
                $e = $jcaughtN72996
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN72996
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
        return ([UserView]$this).getTransformInfoInterface_0()
        return $null
    }
}


