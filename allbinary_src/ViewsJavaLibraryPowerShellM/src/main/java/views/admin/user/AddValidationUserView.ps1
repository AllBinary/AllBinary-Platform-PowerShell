# Generated Code Do Not Modify
# package views.admin.user

class AddValidationUserView : HttpContextView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $user = $null

    [void] initFields_AddValidationUserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AddValidationUserView_1($transformInfoInterface_l) {
        $this.jinit_HttpContextView_1($transformInfoInterface_l)
        $this.initFields_AddValidationUserView()
        $this.user = [NewUserFactory]::getInstance_1($transformInfoInterface_l)
        return $this
    }
    [object] isValid_0() {
        try {
            if ((-not [JR]::isNull([UserEntityFactory]::getInstance_0().getUser_1($this.user.getUserName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User already in existance.', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if (([JR]::eq($this.user.isValid_0(), $false))) {
                return $false
            }
            return $true
        } catch {
            $jcaughtN71523 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71523, [Exception])) {
                $e = $jcaughtN71523
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71523
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not [JR]::isNull([UserEntityFactory]::getInstance_0().getUser_1($this.user.getUserName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User already exists', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('The User Name you selected is already in use.<br/>  Please select another User Name.<br />')
            }
            if (([JR]::eq($this.user.isValid_0(), $false))) {
                $stringBuffer.append_1($this.user.validationInfo_0())
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72027 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72027, [Exception])) {
                $e = $jcaughtN72027
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN72027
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
    [object] view_0() {
        return [ValidationOnlyTempUtil]::getInstance_0().view_1($this)
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpContextView]$this).getTransformInfoInterface_0()
        return $null
    }
}


