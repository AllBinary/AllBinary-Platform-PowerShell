# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

class AnalogLocationInput : JObject {
    [object] $playerId = 0
    [object] $customGPoint = $null
    [object] $rz = 0
    [object] $rightTrigger = 0
    [object] $leftTrigger = 0
    static [object] $NULL_ANALOG_LOCATION_INPUT = $null

    static AnalogLocationInput() {
        [AnalogLocationInput]::NULL_ANALOG_LOCATION_INPUT = [AnalogLocationInput]::new().jinit_AnalogLocationInput_1([JR]::i32(-1))
    }

    [void] initFields_AnalogLocationInput() {
    }
    [object] jinit_AnalogLocationInput_1($playerId_l) {
        $this.jinit_JObject_0()
        $this.initFields_AnalogLocationInput()
        $this.playerId = $playerId_l
        $this.customGPoint = [CustomGPoint]::new().jinit_CustomGPoint_3(0, 0, 0)
        return $this
    }
    [object] getPlayerId_0() {
        return $this.playerId
        return $null
    }
    [object] getCustomGPoint_0() {
        return $this.customGPoint
        return $null
    }
    [object] getRz_0() {
        return $this.rz
        return $null
    }
    [void] setRz_1($rz_l) {
        $this.rz = $rz_l
    }
    [object] getRightTrigger_0() {
        return $this.rightTrigger
        return $null
    }
    [void] setRightTrigger_1($rightTrigger_l) {
        $this.rightTrigger = $rightTrigger_l
    }
    [object] getLeftTrigger_0() {
        return $this.leftTrigger
        return $null
    }
    [void] setLeftTrigger_1($leftTrigger_l) {
        $this.leftTrigger = $leftTrigger_l
    }
}


