# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals

class NewGlobalsValidationView : GlobalsView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_NewGlobalsValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NewGlobalsValidationView_1($transformInfoInterface_l) {
        $this.jinit_GlobalsView_1($transformInfoInterface_l)
        $this.initFields_NewGlobalsValidationView()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            if ($true) {
                [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this)
            }
            return $true
        } catch {
            $jcaughtN70505 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70505, [Exception])) {
                $e = $jcaughtN70505
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70505
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70815 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70815, [Exception])) {
                $e = $jcaughtN70815
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70815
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
        return ([GlobalsView]$this).getTransformInfoInterface_0()
        return $null
    }
}


