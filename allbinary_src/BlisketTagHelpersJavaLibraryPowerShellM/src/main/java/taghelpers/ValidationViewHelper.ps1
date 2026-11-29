# Generated Code Do Not Modify
# package taghelpers

class ValidationViewHelper : ViewHelper {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $viewInterface = $null

    [void] initFields_ValidationViewHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ValidationViewHelper_2($hashMap, $pageContext) {
        $this.jinit_ViewHelper_2($hashMap, $pageContext)
        $this.initFields_ValidationViewHelper()
        $this.viewInterface = $this.getViewObject_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3('Started', $this, $this.commonStrings.IS_VALID)
            }
            return $this.viewInterface.isValid_0()
        } catch {
            $jcaughtN69626 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69626, [Exception])) {
                $e = $jcaughtN69626
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69626
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            return $this.viewInterface.validationInfo_0()
        } catch {
            $jcaughtN69996 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69996, [Exception])) {
                $e = $jcaughtN69996
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'validationInfo()', $e)
            }
            return 'Unknown Validation Error'
            } else {
                throw $jcaughtN69996
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        try {
            return $this.viewInterface.toValidationInfoDoc_0()
        } catch {
            $jcaughtN70225 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70225, [Exception])) {
                $e = $jcaughtN70225
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toValidationInfoDoc()', $e)
            }
            return $null
            } else {
                throw $jcaughtN70225
            }
        }
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        try {
            return $this.viewInterface.toValidationInfoNode_1($document)
        } catch {
            $jcaughtN70453 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70453, [Exception])) {
                $e = $jcaughtN70453
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toValidationInfoNode()', $e)
            }
            return $null
            } else {
                throw $jcaughtN70453
            }
        }
        return $null
    }
}


