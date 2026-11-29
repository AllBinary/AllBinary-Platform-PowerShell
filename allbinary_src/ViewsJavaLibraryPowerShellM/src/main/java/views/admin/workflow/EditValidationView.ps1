# Generated Code Do Not Modify
# package views.admin.workflow

class EditValidationView : WorkFlowView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $workFlowName = $null

    [void] initFields_EditValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditValidationView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowView_1($transformInfoInterface_l)
        $this.initFields_EditValidationView()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $this.workFlowName = $httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1([WorkFlowData]::getInstance_0().NAME)
        return $this
    }
    [object] isValid_0() {
        try {
            if (([JR]::isNull($this.workFlowName))) {
                return $false
            }
            if (([JR]::isNull([WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($this.workFlowName, $this.getTransformInfoInterface_0().getStoreName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('WorkFlow does not exist.', $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            return $true
        } catch {
            $jcaughtN71957 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71957, [Exception])) {
                $e = $jcaughtN71957
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71957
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
            if (([JR]::isNull([WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($this.workFlowName, $this.getTransformInfoInterface_0().getStoreName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('WorkFlow does not exist.', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('WorkFlow does not exist<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72459 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72459, [Exception])) {
                $e = $jcaughtN72459
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN72459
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


