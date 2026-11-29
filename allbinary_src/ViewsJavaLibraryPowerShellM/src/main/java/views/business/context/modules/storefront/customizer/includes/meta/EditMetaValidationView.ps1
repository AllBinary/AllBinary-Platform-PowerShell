# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta

class EditMetaValidationView : MetaView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditMetaValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditMetaValidationView_1($transformInfoInterface_l) {
        $this.jinit_MetaView_1($transformInfoInterface_l)
        $this.initFields_EditMetaValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            return $isValid
        } catch {
            $jcaughtN70258 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70258, [Exception])) {
                $e = $jcaughtN70258
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70258
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70531 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70531, [Exception])) {
                $e = $jcaughtN70531
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70531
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
        return ([MetaView]$this).getTransformInfoInterface_0()
        return $null
    }
}


