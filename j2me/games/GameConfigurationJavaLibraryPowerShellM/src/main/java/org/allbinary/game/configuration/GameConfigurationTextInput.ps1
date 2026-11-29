# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfigurationTextInput : JObject {
    [object] $label = $null
    [object] $text = $null
    static [object] $hashtable = $null
    static [object] $SIMULATOR_IP = $null
    static [object] $SIMULATOR_PORT = $null

    static GameConfigurationTextInput() {
        [GameConfigurationTextInput]::hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        [GameConfigurationTextInput]::SIMULATOR_IP = [GameConfigurationTextInput]::new().jinit_GameConfigurationTextInput_2('IP: ', '192.168.1.3')
        [GameConfigurationTextInput]::SIMULATOR_PORT = [GameConfigurationTextInput]::new().jinit_GameConfigurationTextInput_2('Port: ', '8010')
    }

    [void] initFields_GameConfigurationTextInput() {
        $this.label = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.text = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_GameConfigurationTextInput_2($label_l, $text_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameConfigurationTextInput()
        $this.setText_1($text_l)
        $this.setLabel_1($label_l)
        [GameConfigurationTextInput]::hashtable.put_2($this.getLabel_0(), $this)
        return $this
    }
    static [void] update_1($textField) {
        $anyType = $textField.getLabel_0()
        $gameConfigurationTextInput = [GameConfigurationTextInput]::hashtable.get_1($anyType)
        $gameConfigurationTextInput.setText_1($textField.getString_0())
    }
    [void] setText_1($text_l) {
        $this.text = $text_l
    }
    [object] getText_0() {
        return $this.text
        return $null
    }
    [void] setLabel_1($label_l) {
        $this.label = $label_l
    }
    [object] getLabel_0() {
        return $this.label
        return $null
    }
    static [object] getHashtable_0() {
        return [GameConfigurationTextInput]::hashtable
        return $null
    }
}


