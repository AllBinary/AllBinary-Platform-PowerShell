# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals

class InsertGlobalsValidationView : GlobalsView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_InsertGlobalsValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertGlobalsValidationView_1($transformInfoInterface_l) {
        $this.jinit_GlobalsView_1($transformInfoInterface_l)
        $this.initFields_InsertGlobalsValidationView()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this)
            return $isValid
        } catch {
            $jcaughtN70451 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70451, [Exception])) {
                $e = $jcaughtN70451
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70451
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70781 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70781, [Exception])) {
                $e = $jcaughtN70781
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70781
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
        return ([GlobalsView]$this).getTransformInfoInterface_0()
        return $null
    }
}


