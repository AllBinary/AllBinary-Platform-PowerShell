# Generated Code Do Not Modify
# package views.admin.workflow

class WorkflowsValidationView : WorkFlowsView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_WorkflowsValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WorkflowsValidationView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowsView_1($transformInfoInterface_l)
        $this.initFields_WorkflowsValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN70137 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70137, [Exception])) {
                $e = $jcaughtN70137
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70137
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Please Contact Administrator')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70371 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70371, [Exception])) {
                $e = $jcaughtN70371
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70371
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
        return ([WorkFlowsView]$this).getTransformInfoInterface_0()
        return $null
    }
}


