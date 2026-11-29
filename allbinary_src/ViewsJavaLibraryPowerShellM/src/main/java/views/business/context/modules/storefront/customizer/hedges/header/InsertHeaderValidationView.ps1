# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header

class InsertHeaderValidationView : TopBarView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $LOGOPATH = $null

    [void] initFields_InsertHeaderValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.LOGOPATH = 'logo/'
    }
    [object] jinit_InsertHeaderValidationView_1($transformInfoInterface_l) {
        $this.jinit_TopBarView_1($transformInfoInterface_l)
        $this.initFields_InsertHeaderValidationView()
        $multipartRequestHashMap = [MultipartRequestParams]::new().jinit_MultipartRequestParams_1($this.getPageContext_0()).toHashMap_0()
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getWeblisketSession_0().getStoreName_0())
        $fullPath = (([URLGLOBALS]::getWebappPath_0() + $storeFrontInterface.getCurrentHostNamePath_0()) + $this.LOGOPATH)
        $multipartRequestHashMap.put_2([LogoData]::getInstance_0().IMAGEPATH, $fullPath)
        $this.heading = [HeadingValidation]::new().jinit_HeadingValidation_1($multipartRequestHashMap)
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('topbarValidation', $this, $this.commonStrings.IS_VALID)
            }
            $isValid = $this.heading.isValid_0()
            if (([JR]::eq($isValid, $true))) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this)
            }
            return $isValid
        } catch {
            $jcaughtN72714 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72714, [Exception])) {
                $e = $jcaughtN72714
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN72714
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
            $jcaughtN73201 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73201, [Exception])) {
                $e = $jcaughtN73201
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN73201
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


