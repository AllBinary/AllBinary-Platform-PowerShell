# Generated Code Do Not Modify
# package views.admin.user

class NewUserView : UserView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewUserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewUserView_1($transformInfoInterface_l) {
        $this.jinit_UserView_1($transformInfoInterface_l)
        $this.initFields_NewUserView()
        $this.user = [NewUserFactory]::getInstance_0()
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN70520 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70520, [Exception])) {
                $e = $jcaughtN70520
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70520
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Please Contact Administrator')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70754 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70754, [Exception])) {
                $e = $jcaughtN70754
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70754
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


