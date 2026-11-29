# Generated Code Do Not Modify
# package views.admin.workflow

class AddValidationView : WorkFlowView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_AddValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_AddValidationView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowView_1($transformInfoInterface_l)
        $this.initFields_AddValidationView()
        $this.workFlowInterface = [NewWorkFlowFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $this.getPropertiesHashMap_0(), $this.getPageContext_0())
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN71882 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71882, [Exception])) {
                $e = $jcaughtN71882
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71882
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not [JR]::isNull([WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($this.workFlowInterface.getName_0(), $this.getTransformInfoInterface_0().getStoreName_0())))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Workflow already exist', $this, 'validationInfo()')
                }
                $stringBuffer.append_1('The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72120 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72120, [Exception])) {
                $e = $jcaughtN72120
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN72120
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


