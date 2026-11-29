# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header

class EditHeaderValidationView : TopBarView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditHeaderValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditHeaderValidationView_1($transformInfoInterface_l) {
        $this.jinit_TopBarView_1($transformInfoInterface_l)
        $this.initFields_EditHeaderValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $this.heading = [HeadingValidation]::new().jinit_HeadingValidation_1([CustomizerUtil]::getInstance_0().getViewDataForComponentsInObjectConfig_1($this.getTransformInfoInterface_0()))
            $isValid = $this.heading.isValid_0()
            return $isValid
        } catch {
            $jcaughtN70628 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70628, [Exception])) {
                $e = $jcaughtN70628
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70628
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.heading.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70973 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70973, [Exception])) {
                $e = $jcaughtN70973
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70973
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
        return ([TopBarView]$this).getTransformInfoInterface_0()
        return $null
    }
}


