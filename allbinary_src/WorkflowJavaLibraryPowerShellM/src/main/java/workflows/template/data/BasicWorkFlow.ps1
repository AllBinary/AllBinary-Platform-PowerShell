# Generated Code Do Not Modify
# package workflows.template.data

class BasicWorkFlow : JObject {
    static [string] $jinterfaces = ' WorkFlowInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $validationDomNodeInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null

    [void] initFields_BasicWorkFlow() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_BasicWorkFlow_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicWorkFlow()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().WORKFLOW)) {
            $this.logUtil.putF_3(('Properties: ' + $propertiesHashMap_l.toString_0()), $this, 'BasicWorkFlow()')
        }
        $this.propertiesHashMap = $propertiesHashMap_l
        $this.pageContext = $pageContext_l
        $this.validationDomNodeInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $propertiesHashMap_l, $pageContext_l)
        return $this
    }
    [object] getName_0() {
        return $this.getPropertiesHashMap_0().get_1([WorkFlowData]::getInstance_0().NAME)
        return $null
    }
    [object] getPropertiesHashMap_0() {
        return $this.propertiesHashMap
        return $null
    }
    [object] getPageContext_0() {
        return $this.pageContext
        return $null
    }
    [object] process_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().WORKFLOW)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
        }
        if ($this.validationDomNodeInterface.isValid_0().booleanValue_0()) {
            $this.pageContext.getOut_0().print_1($this.validationDomNodeInterface.view_0())
            return [JInteger]::valueOf_1([TagSupport]::EVAL_BODY_INCLUDE)
        } else {
            $this.pageContext.getOut_0().print_1($this.validationDomNodeInterface.validationInfo_0())
            return [JInteger]::valueOf_1([TagSupport]::SKIP_BODY)
        }
        return $null
    }
}


