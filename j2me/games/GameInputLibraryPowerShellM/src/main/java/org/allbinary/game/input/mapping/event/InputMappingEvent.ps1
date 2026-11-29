# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event

class InputMappingEvent : AllBinaryEventObject {
    [object] $inputToGameKeyMapping = $null

    [void] initFields_InputMappingEvent() {
        $this.inputToGameKeyMapping = [InputToGameKeyMapping]::getNullInstance_0()
    }
    [object] jinit_InputMappingEvent_1($anyType) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_InputMappingEvent()
        return $this
    }
    [void] setInputToGameKeyMapping_1($inputToGameKeyMapping_l) {
        $this.inputToGameKeyMapping = $inputToGameKeyMapping_l
    }
    [object] getInputToGameKeyMapping_0() {
        return $this.inputToGameKeyMapping
        return $null
    }
}


