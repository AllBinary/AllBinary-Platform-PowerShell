# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class InsertCssValidationView : CssCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_InsertCssValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertCssValidationView_1($transformInfoInterface_l) {
        $this.jinit_CssCustomizerView_1($transformInfoInterface_l)
        $this.initFields_InsertCssValidationView()
        $requestHashMap = [NameSpaceRequestParams]::new().jinit_NameSpaceRequestParams_1($this.getPageContext_0()).toHashMap_0()
        $this.styleValidationInterface = [CssStyleValidation]::new().jinit_CssStyleValidation_1($requestHashMap)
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
            if (([JR]::eq($isValid, $true))) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.styleValidationInterface)
            }
            return $isValid
        } catch {
            $jcaughtN71071 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71071, [Exception])) {
                $e = $jcaughtN71071
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71071
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71567 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71567, [Exception])) {
                $e = $jcaughtN71567
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71567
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
            $jcaughtN71911 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71911, [Exception])) {
                $e = $jcaughtN71911
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71911
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([CssCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


