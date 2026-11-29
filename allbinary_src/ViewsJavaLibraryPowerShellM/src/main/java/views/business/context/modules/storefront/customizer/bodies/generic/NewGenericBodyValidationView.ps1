# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic

class NewGenericBodyValidationView : GenericBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewGenericBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewGenericBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_GenericBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_NewGenericBodyValidationView()
        $this.body = [GenericBodyValidation]::new().jinit_GenericBodyValidation_0()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ($true) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.body)
            }
            return $true
        } catch {
            $jcaughtN70601 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70601, [Exception])) {
                $e = $jcaughtN70601
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70601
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
            $jcaughtN70919 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70919, [Exception])) {
                $e = $jcaughtN70919
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70919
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
        return ([GenericBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


