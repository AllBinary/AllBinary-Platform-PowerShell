# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyNameDefaultComboBoxModelFactory : JObject {

    [void] initFields_KeyNameDefaultComboBoxModelFactory() {
    }
    [object] jinit_KeyNameDefaultComboBoxModelFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeyNameDefaultComboBoxModelFactory()
        return $this
    }
    static [object] getInstance_0() {
        $defaultComboBoxModel = [DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_0()
        $keyArray = [KeySingletonFactory]::getArray_0()
        $index = 0
        for (; ($index -lt $keyArray.Length); $index++) {
            $keyAsString = [KeyEvent]::getKeyText_1($keyArray[$index])
            $defaultComboBoxModel.addElement_1($keyAsString)
        }
        return $defaultComboBoxModel
        return $null
    }
}


