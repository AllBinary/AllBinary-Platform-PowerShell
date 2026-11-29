# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi

class InputAutomationModuleServiceConsumer : InputAutomationServiceConsumer {

    [void] initFields_InputAutomationModuleServiceConsumer() {
    }
    [object] jinit_InputAutomationModuleServiceConsumer_1($bundleContext_l) {
        $this.jinit_InputAutomationServiceConsumer_3([InputAutomationModuleServiceInterface].getName_0(), $bundleContext_l, [InputAutomationModuleOSGIServiceVisitor]::new().jinit_InputAutomationModuleOSGIServiceVisitor_0())
        $this.initFields_InputAutomationModuleServiceConsumer()
        return $this
    }
}


