# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration

class InputAutomationConfigurationUtil : JObject {

    [void] initFields_InputAutomationConfigurationUtil() {
    }
    [object] jinit_InputAutomationConfigurationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationConfigurationUtil()
        return $this
    }
    static [object] getChangeEvent_1($inputAutomationModuleInterface) {
        $inputAutomationModuleConfiguration = [InputAutomationModuleConfiguration]::new().jinit_InputAutomationModuleConfiguration_1($inputAutomationModuleInterface)
        $inputAutomationConfigurationModuleChangeEvent = [InputAutomationConfigurationModuleChangeEvent]::new().jinit_InputAutomationConfigurationModuleChangeEvent_1($inputAutomationModuleConfiguration)
        return $inputAutomationConfigurationModuleChangeEvent
        return $null
    }
}


