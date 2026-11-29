# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals

class EditGlobalsValidationView : GlobalsView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditGlobalsValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditGlobalsValidationView_1($transformInfoInterface_l) {
        $this.jinit_GlobalsView_1($transformInfoInterface_l)
        $this.initFields_EditGlobalsValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            return $isValid
        } catch {
            $jcaughtN70253 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70253, [Exception])) {
                $e = $jcaughtN70253
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70253
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70526 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70526, [Exception])) {
                $e = $jcaughtN70526
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70526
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
        return ([GlobalsView]$this).getTransformInfoInterface_0()
        return $null
    }
}


