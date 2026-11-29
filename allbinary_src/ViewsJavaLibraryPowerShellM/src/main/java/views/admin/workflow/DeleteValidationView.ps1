# Generated Code Do Not Modify
# package views.admin.workflow

class DeleteValidationView : WorkFlowView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $workFlowName = $null

    [void] initFields_DeleteValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DeleteValidationView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowView_1($transformInfoInterface_l)
        $this.initFields_DeleteValidationView()
        $this.workFlowName = $this.getPageContext_0().getRequest_0().getParameter_1([WorkFlowData]::getInstance_0().NAME)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Name: ' + $this.workFlowName), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] isValid_0() {
        try {
            if (([JR]::isNull($this.workFlowName))) {
                return $false
            }
            if (([JR]::isNull([WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($this.workFlowName, $this.getWeblisketSession_0().getStoreName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('WorkFlow does not exist.', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            return $true
        } catch {
            $jcaughtN71181 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71181, [Exception])) {
                $e = $jcaughtN71181
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71181
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::isNull($this.workFlowName))) {
                $stringBuffer.append_1('WorkFlow name is invalid<br />')
            }
            if (([JR]::isNull([WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($this.workFlowName, $this.getWeblisketSession_0().getStoreName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('WorkFlow does not exist.', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('WorkFlow does not exist<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71683 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71683, [Exception])) {
                $e = $jcaughtN71683
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71683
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


