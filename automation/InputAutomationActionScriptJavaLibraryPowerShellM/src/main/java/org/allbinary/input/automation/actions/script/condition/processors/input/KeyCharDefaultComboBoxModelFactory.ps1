# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyCharDefaultComboBoxModelFactory : JObject {

    [void] initFields_KeyCharDefaultComboBoxModelFactory() {
    }
    [object] jinit_KeyCharDefaultComboBoxModelFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeyCharDefaultComboBoxModelFactory()
        return $this
    }
    static [object] getInstance_0() {
        $defaultComboBoxModel = [DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_0()
        $keyArray = [KeySingletonFactory]::getArray_0()
        $index = 0
        for (; ($index -lt $keyArray.Length); $index++) {
            $nextKey = $keyArray[$index]
            $keyStroke = [KeyStroke]::getKeyStroke_2($nextKey.intValue_0(), 0)
            $keyChar = [KeyStrokeMap]::getChar_1($keyStroke)
            $defaultComboBoxModel.addElement_1([JCharacter]::toString_1($keyChar))
        }
        return $defaultComboBoxModel
        return $null
    }
}


