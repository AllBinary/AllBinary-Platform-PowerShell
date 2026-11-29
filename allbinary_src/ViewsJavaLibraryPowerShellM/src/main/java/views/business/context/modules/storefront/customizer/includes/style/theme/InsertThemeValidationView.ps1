# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme

class InsertThemeValidationView : ThemeCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $requestHashMap = $null

    [void] initFields_InsertThemeValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertThemeValidationView_1($transformInfoInterface_l) {
        $this.jinit_ThemeCustomizerView_1($transformInfoInterface_l)
        $this.initFields_InsertThemeValidationView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, 'started')
        }
        $this.requestHashMap = [NameSpaceRequestParams]::new().jinit_NameSpaceRequestParams_1($this.getPageContext_0()).toHashMap_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, 'begin loading theme')
        }
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Started Validation', $this, $this.commonStrings.IS_VALID)
            }
            $themeValidation = [ThemeValidation]::new().jinit_ThemeValidation_2($this.getTransformInfoInterface_0(), $this.requestHashMap)
            if (([JR]::eq($themeValidation.isValid_0(), $false))) {
                $isValid = $false
            }
            $this.validationInterface = $themeValidation.getCssStyleValidation_0()
            $isValid = $this.validationInterface.isValid_0()
            if (([JR]::eq($isValid, $true))) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.validationInterface)
            }
            return $isValid
        } catch {
            $jcaughtN71374 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71374, [Exception])) {
                $e = $jcaughtN71374
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71374
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72083 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72083, [Exception])) {
                $e = $jcaughtN72083
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN72083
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
        try {
            return [StoreCustomizerComponentUtil]::getInstance_0().generate_2($this.abeClientInformation, $this.getTransformInfoInterface_0())
        } catch {
            $jcaughtN72427 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72427, [Exception])) {
                $e = $jcaughtN72427
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72427
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([ThemeCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


