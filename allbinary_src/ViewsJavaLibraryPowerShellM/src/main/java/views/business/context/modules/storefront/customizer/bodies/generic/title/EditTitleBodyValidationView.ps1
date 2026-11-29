# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title

class EditTitleBodyValidationView : TitleBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditTitleBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditTitleBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_TitleBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_EditTitleBodyValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $document = [CustomizerUtil]::getInstance_0().getViewDataForComponentsInObjectConfig_1($this.getTransformInfoInterface_0())
            $this.titleBody = [TitleBodyValidation]::new().jinit_TitleBodyValidation_1($document)
            $isValid = $this.titleBody.isValid_0()
            return $isValid
        } catch {
            $jcaughtN70548 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70548, [Exception])) {
                $e = $jcaughtN70548
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70548
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.titleBody.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70928 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70928, [Exception])) {
                $e = $jcaughtN70928
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70928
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
        return ([TitleBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


