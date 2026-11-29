# Generated Code Do Not Modify
# package views.admin.workflow

class NewView : WorkFlowView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_NewView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_NewView_1($transformInfoInterface_l) {
        $this.jinit_WorkFlowView_1($transformInfoInterface_l)
        $this.initFields_NewView()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $this.workFlowInterface = [NewWorkFlowFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $httpTransformInfoInterface.getPropertiesHashMap_0().get_1([DynamicObjectData]::NAME))
        return $this
    }
    [object] isValid_0() {
        try {
            return $true
        } catch {
            $jcaughtN71345 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71345, [Exception])) {
                $e = $jcaughtN71345
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71345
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
            $jcaughtN71579 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71579, [Exception])) {
                $e = $jcaughtN71579
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN71579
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


