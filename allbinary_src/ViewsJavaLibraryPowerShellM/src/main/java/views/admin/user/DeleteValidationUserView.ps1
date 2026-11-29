# Generated Code Do Not Modify
# package views.admin.user

class DeleteValidationUserView : UserView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $userName = $null

    [void] initFields_DeleteValidationUserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DeleteValidationUserView_1($transformInfoInterface_l) {
        $this.jinit_UserView_1($transformInfoInterface_l)
        $this.initFields_DeleteValidationUserView()
        $httpServletRequest = $this.getPageContext_0().getRequest_0()
        $hashMap = [RequestParams]::new().jinit_RequestParams_1($httpServletRequest).toHashMap_0()
        $this.userName = [UserName]::new().jinit_UserName_1($hashMap).get_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('User Name: ' + $this.userName), $this, $this.commonStrings.CONSTRUCTOR)
        }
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
            return $true
        } catch {
            $jcaughtN71872 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71872, [Exception])) {
                $e = $jcaughtN71872
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71872
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::eq([UserName]::getInstance_0().isValid_1($this.userName), $true))) {
                $this.user = [UserEntityFactory]::getInstance_0().getUser_1($this.userName)
                if (([JR]::isNull($this.user))) {
                    $stringBuffer.append_1('User does not exist.<br />')
                }
            } else {
                $stringBuffer.append_1('User Name is not valid.<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72311 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72311, [Exception])) {
                $e = $jcaughtN72311
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN72311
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


