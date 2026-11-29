# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class NewCssValidationView : CssCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewCssValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewCssValidationView_1($transformInfoInterface_l) {
        $this.jinit_CssCustomizerView_1($transformInfoInterface_l)
        $this.initFields_NewCssValidationView()
        $this.styleValidationInterface = [CssStyleValidation]::new().jinit_CssStyleValidation_0()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ($true) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.styleValidationInterface)
            }
            return $true
        } catch {
            $jcaughtN70674 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70674, [Exception])) {
                $e = $jcaughtN70674
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70674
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
            $jcaughtN70992 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70992, [Exception])) {
                $e = $jcaughtN70992
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70992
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


