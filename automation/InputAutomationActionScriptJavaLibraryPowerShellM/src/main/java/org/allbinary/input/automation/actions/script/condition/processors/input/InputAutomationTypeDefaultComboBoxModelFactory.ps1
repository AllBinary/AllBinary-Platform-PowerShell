# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class InputAutomationTypeDefaultComboBoxModelFactory : JObject {

    [void] initFields_InputAutomationTypeDefaultComboBoxModelFactory() {
    }
    [object] jinit_InputAutomationTypeDefaultComboBoxModelFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationTypeDefaultComboBoxModelFactory()
        return $this
    }
    static [object] getInstance_0() {
        $defaultComboBoxModel = [DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_0()
        $set = [InputRobotFactory]::getInstance_0().get_0().keySet_0()
        $nameArray = $set.toArray_0()
        $size = $nameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $defaultComboBoxModel.addElement_1($nameArray[$index])
        }
        return $defaultComboBoxModel
        return $null
    }
}


