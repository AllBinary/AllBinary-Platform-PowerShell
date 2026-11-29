# Generated Code Do Not Modify
# package views.admin.workflow

class UpdateView : WorkFlowView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_UpdateView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UpdateView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowView_1($transformInfoInterface_l)
        $this.initFields_UpdateView()
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN70157 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70157, [Exception])) {
                $e = $jcaughtN70157
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70157
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70395 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70395, [Exception])) {
                $e = $jcaughtN70395
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70395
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
        return ([WorkFlowView]$this).getTransformInfoInterface_0()
        return $null
    }
}


