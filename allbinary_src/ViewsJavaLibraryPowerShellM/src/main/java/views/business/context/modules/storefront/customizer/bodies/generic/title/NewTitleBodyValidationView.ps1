# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title

class NewTitleBodyValidationView : TitleBodyCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewTitleBodyValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewTitleBodyValidationView_1($transformInfoInterface_l) {
        $this.jinit_TitleBodyCustomizerView_1($transformInfoInterface_l)
        $this.initFields_NewTitleBodyValidationView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, 'NewTitleBodyValidationView()')
        }
        $this.titleBody = [TitleBodyValidation]::new().jinit_TitleBodyValidation_0()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('View Name: ' + $this.getTransformInfoInterface_0().getName_0()), $this, $this.commonStrings.IS_VALID)
            }
            if ($true) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this.titleBody)
            }
            return $true
        } catch {
            $jcaughtN70843 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70843, [Exception])) {
                $e = $jcaughtN70843
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70843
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
            $jcaughtN71299 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71299, [Exception])) {
                $e = $jcaughtN71299
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71299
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
        return ([TitleBodyCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


