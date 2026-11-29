# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi

class InputAutomationModuleServiceFactory : JObject {
    static [string] $jinterfaces = ' ServiceFactory '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputAutomationModuleInterfaceArray = $null

    [void] initFields_InputAutomationModuleServiceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleServiceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleServiceFactory()
        return $this
    }
    [object] getService_2($bundle, $registration) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getService')
        return [InputAutomationModuleService]::new().jinit_InputAutomationModuleService_1($this.getInputAutomationModuleInterfaceArray_0())
        return $null
    }
    [void] ungetService_3($bundle, $registration, $service) {
    }
    [object] getInputAutomationModuleInterfaceArray_0() {
        return $this.inputAutomationModuleInterfaceArray
        return $null
    }
    [void] setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray_l) {
        $this.inputAutomationModuleInterfaceArray = $inputAutomationModuleInterfaceArray_l
    }
}


