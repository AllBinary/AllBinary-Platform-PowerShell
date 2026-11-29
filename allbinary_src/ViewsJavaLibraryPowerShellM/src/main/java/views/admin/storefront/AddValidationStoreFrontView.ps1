# Generated Code Do Not Modify
# package views.admin.storefront

class AddValidationStoreFrontView : HttpContextView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $newStoreFrontInterface = $null

    [void] initFields_AddValidationStoreFrontView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AddValidationStoreFrontView_1($transformInfoInterface_l) {
        $this.jinit_HttpContextView_1($transformInfoInterface_l)
        $this.initFields_AddValidationStoreFrontView()
        $this.newStoreFrontInterface = [StoreFront]::new().jinit_StoreFront_1($this.getPageContext_0().getRequest_0())
        if (([JR]::isNull($this.newStoreFrontInterface.getName_0()))) {
            $this.newStoreFrontInterface.setName_1($this.getWeblisketSession_0().getStoreName_0())
        }
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if (([JR]::eq($this.newStoreFrontInterface.isValid_0(), $false))) {
                $valid = $false
            }
            if ((-not [JR]::isNull([StoreFrontFactory]::getInstance_1($this.newStoreFrontInterface.getName_0())))) {
                $valid = $false
            }
            if ([AbFile]::createAbFileFromAbPath_1([AbPath]::new().jinit_AbPath_2($this.getStoreViewsPath_0(), [StringUtil]::getInstance_0().EMPTY_STRING)).isFile_0()) {
                $valid = $false
            }
            return $valid
        } catch {
            $jcaughtN73173 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73173, [Exception])) {
                $e = $jcaughtN73173
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN73173
            }
        }
        return $null
    }
    [object] getStoreViewsPath_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($this.newStoreFrontInterface.getName_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::eq($this.newStoreFrontInterface.isValid_0(), $false))) {
                $stringBuffer.append_1($this.newStoreFrontInterface.validationInfo_0())
            }
            if ((-not [JR]::isNull([StoreFrontFactory]::getInstance_1($this.newStoreFrontInterface.getName_0())))) {
                $stringBuffer.append_1('Store name already used<br/>')
            }
            if ([AbFile]::createAbFileFromAbPath_1([AbPath]::new().jinit_AbPath_2($this.getStoreViewsPath_0(), [StringUtil]::getInstance_0().EMPTY_STRING)).isFile_0()) {
                $stringBuffer.append_1('Store name clashes with template name<br/>')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN73965 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73965, [Exception])) {
                $e = $jcaughtN73965
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN73965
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
        return ([HttpContextView]$this).getTransformInfoInterface_0()
        return $null
    }
}


