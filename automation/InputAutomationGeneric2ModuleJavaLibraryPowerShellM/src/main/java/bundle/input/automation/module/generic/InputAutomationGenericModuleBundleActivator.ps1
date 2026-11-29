# Generated Code Do Not Modify
# package bundle.input.automation.module.generic

class InputAutomationGenericModuleBundleActivator : InputAutomationModuleBundleActivator {

    [void] initFields_InputAutomationGenericModuleBundleActivator() {
    }
    [object] jinit_InputAutomationGenericModuleBundleActivator_0() {
        $this.jinit_InputAutomationModuleBundleActivator_0()
        $this.initFields_InputAutomationGenericModuleBundleActivator()
        return $this
    }
    [void] init_0() {
        $inputAutomationGenericModuleServiceFactory = [InputAutomationGenericModuleServiceFactory]::getInstance_0()
        $this.setInputAutomationModuleInterface_1($inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray_0())
        $this.setServiceFactory_1($inputAutomationGenericModuleServiceFactory)
    }
}


