# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic

class InsertGenericBodyValidationView : GenericBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_InsertGenericBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertGenericBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_GenericBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_InsertGenericBodyValidationView()
        $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($this.getPageContext_0()).toHashMap_0()
        $this.body = [GenericBodyValidation]::new().jinit_GenericBodyValidation_1($requestHashMap)
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Started Validation', $this, $this.commonStrings.IS_VALID)
            }
            $isValid = $this.body.isValid_0()
            if (([JR]::eq($isValid, $true))) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.body)
            }
            return $isValid
        } catch {
            $jcaughtN70922 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70922, [Exception])) {
                $e = $jcaughtN70922
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70922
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
            $jcaughtN71417 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71417, [Exception])) {
                $e = $jcaughtN71417
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71417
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
            $jcaughtN71799 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71799, [Exception])) {
                $e = $jcaughtN71799
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71799
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([GenericBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


