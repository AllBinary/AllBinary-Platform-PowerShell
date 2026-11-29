# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class EditCssValidationView : CssCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditCssValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditCssValidationView_1($transformInfoInterface_l) {
        $this.jinit_CssCustomizerView_1($transformInfoInterface_l)
        $this.initFields_EditCssValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $document = [CustomizerUtil]::getInstance_0().getViewDataForComponentsInObjectConfig_1($this.getTransformInfoInterface_0())
            $this.styleValidationInterface = [EditCssStyleValidation]::new().jinit_EditCssStyleValidation_1($document)
            $isValid = $this.styleValidationInterface.isValid_0()
            return $isValid
        } catch {
            $jcaughtN70546 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70546, [Exception])) {
                $e = $jcaughtN70546
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70546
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
            $jcaughtN70926 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70926, [Exception])) {
                $e = $jcaughtN70926
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70926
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
        return ([CssCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


