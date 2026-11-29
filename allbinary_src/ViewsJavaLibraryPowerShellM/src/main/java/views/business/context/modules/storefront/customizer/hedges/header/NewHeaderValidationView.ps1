# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header

class NewHeaderValidationView : TopBarView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewHeaderValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewHeaderValidationView_1($transformInfoInterface_l) {
        $this.jinit_TopBarView_1($transformInfoInterface_l)
        $this.initFields_NewHeaderValidationView()
        $this.heading = [HeadingValidation]::new().jinit_HeadingValidation_0()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this)
            return $true
        } catch {
            $jcaughtN70749 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70749, [Exception])) {
                $e = $jcaughtN70749
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70749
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
            $jcaughtN71048 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71048, [Exception])) {
                $e = $jcaughtN71048
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71048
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


