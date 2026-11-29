# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic

class EditGenericBodyValidationView : GenericBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditGenericBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditGenericBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_GenericBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_EditGenericBodyValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $document = [CustomizerUtil]::getInstance_0().getViewDataForComponentsInObjectConfig_1($this.getTransformInfoInterface_0())
            $this.body = [GenericBodyValidation]::new().jinit_GenericBodyValidation_1($document)
            $isValid = $this.body.isValid_0()
            return $isValid
        } catch {
            $jcaughtN70426 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70426, [Exception])) {
                $e = $jcaughtN70426
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70426
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.body.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70806 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70806, [Exception])) {
                $e = $jcaughtN70806
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70806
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
        return ([GenericBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


