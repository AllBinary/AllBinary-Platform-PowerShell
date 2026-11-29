# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme

class NewThemeValidationView : CssCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewThemeValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewThemeValidationView_1($transformInfoInterface_l) {
        $this.jinit_CssCustomizerView_1($transformInfoInterface_l)
        $this.initFields_NewThemeValidationView()
        $this.styleValidationInterface = [CssStyleValidation]::new().jinit_CssStyleValidation_0()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.styleValidationInterface)
            return $true
        } catch {
            $jcaughtN70664 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70664, [Exception])) {
                $e = $jcaughtN70664
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70664
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.styleValidationInterface.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70971 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70971, [Exception])) {
                $e = $jcaughtN70971
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70971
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
        return ([CssCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


