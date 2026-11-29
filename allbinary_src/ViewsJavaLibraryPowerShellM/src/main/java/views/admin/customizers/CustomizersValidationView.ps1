# Generated Code Do Not Modify
# package views.admin.customizers

class CustomizersValidationView : CustomizersView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_CustomizersValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CustomizersValidationView_1($transformInfoInterface_l) {
        $this.jinit_CustomizersView_1($transformInfoInterface_l)
        $this.initFields_CustomizersValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            if (($this.customizersVector.size_0() -gt 0)) {
                return $true
            } else {
                return $false
            }
        } catch {
            $jcaughtN70094 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70094, [Exception])) {
                $e = $jcaughtN70094
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70094
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            return 'No Customizers'
        } catch {
            $jcaughtN70387 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70387, [Exception])) {
                $e = $jcaughtN70387
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70387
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
        return ([CustomizersView]$this).getTransformInfoInterface_0()
        return $null
    }
}


