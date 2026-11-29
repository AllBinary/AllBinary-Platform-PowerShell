# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title

class InsertTitleBodyValidationView : TitleBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_InsertTitleBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertTitleBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_TitleBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_InsertTitleBodyValidationView()
        $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($this.getPageContext_0()).toHashMap_0()
        $this.titleBody = [TitleBodyValidation]::new().jinit_TitleBodyValidation_1($requestHashMap)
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
            $isValid = $this.titleBody.isValid_0()
            if (([JR]::eq($isValid, $true))) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.titleBody)
            }
            return $isValid
        } catch {
            $jcaughtN71044 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71044, [Exception])) {
                $e = $jcaughtN71044
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71044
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
            $jcaughtN71539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71539, [Exception])) {
                $e = $jcaughtN71539
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71539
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
            $jcaughtN71921 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71921, [Exception])) {
                $e = $jcaughtN71921
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71921
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([TitleBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


