# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi

class InputAutomationRobotUtil : JObject {

    [void] initFields_InputAutomationRobotUtil() {
    }
    [object] jinit_InputAutomationRobotUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationRobotUtil()
        return $this
    }
    static [object] getChangeEvent_1($inputRobotInterface) {
        $inputAutomationRobotInterfaceWrapper = [InputAutomationRobotInterfaceWrapper]::new().jinit_InputAutomationRobotInterfaceWrapper_1($inputRobotInterface)
        $inputAutomationRobotChangeEvent = [InputAutomationRobotChangeEvent]::new().jinit_InputAutomationRobotChangeEvent_1($inputAutomationRobotInterfaceWrapper)
        return $inputAutomationRobotChangeEvent
        return $null
    }
}


