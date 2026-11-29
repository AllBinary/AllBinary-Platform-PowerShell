# Generated Code Do Not Modify
# package views.generic.user

class EditValidationUserView : UserView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $userName = $null

    [void] initFields_EditValidationUserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditValidationUserView_1($transformInfoInterface) {
        $this.jinit_UserView_1($transformInfoInterface)
        $this.initFields_EditValidationUserView()
        $this.userName = $this.getWeblisketSession_0().getUserName_0()
        return $this
    }
    [object] isValid_0() {
        try {
            if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.userName), $true))) {
                $this.user = [UserEntityFactory]::getInstance_0().getUser_1($this.userName)
                if (([JR]::isNull($this.user))) {
                    return $false
                }
            } else {
                return $false
            }
            return $this.user.isValid_0()
        } catch {
            $jcaughtN71375 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71375, [Exception])) {
                $e = $jcaughtN71375
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71375
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ([UserName]::getInstance_0().isValid_1($this.userName).booleanValue_0()) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User Name is valid', $this, 'validationInfo()')
                }
                $this.user = [UserEntityFactory]::getInstance_0().getUser_1($this.userName)
                if (([JR]::isNull($this.user))) {
                    $stringBuffer.append_1('User does not exist.<br />')
                    return $stringBuffer.toString_0()
                }
            } else {
                $stringBuffer.append_1('User Name is not valid.<br />')
                return $stringBuffer.toString_0()
            }
            if (([JR]::eq($this.user.isValid_0(), $false))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('User exists but is invalid - Probably manually modified', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('User data is not valid - Please call administrator.<br />')
                $stringBuffer.append_1($this.user.validationInfo_0())
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71810 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71810, [Exception])) {
                $e = $jcaughtN71810
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71810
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


