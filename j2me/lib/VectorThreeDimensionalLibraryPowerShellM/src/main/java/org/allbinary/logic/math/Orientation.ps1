# Generated Code Do Not Modify
# package org.allbinary.logic.math

class Orientation : JObject {
    [object] $yaw = $null
    [object] $pitch = $null
    [object] $roll = $null
    static [object] $NONE = $null
    static [object] $SINGLETON = $null

    static Orientation() {
        [Orientation]::NONE = [Orientation]::new().jinit_Orientation_3(0, 0, 0)
        [Orientation]::SINGLETON = [Orientation]::new().jinit_Orientation_3(0, 0, 0)
    }

    [void] initFields_Orientation() {
        $this.yaw = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.pitch = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.roll = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
    }
    static [object] getInstance_3($yaw_l, $pitch_l, $roll_l) {
        [Orientation]::SINGLETON.yaw.setint_1($yaw_l)
        [Orientation]::SINGLETON.pitch.setint_1($pitch_l)
        [Orientation]::SINGLETON.roll.setint_1($roll_l)
        return [Orientation]::SINGLETON
        return $null
    }
    [object] jinit_Orientation_3($yaw_l, $pitch_l, $roll_l) {
        $this.jinit_JObject_0()
        $this.initFields_Orientation()
        $this.yaw.setint_1($yaw_l)
        $this.pitch.setint_1($pitch_l)
        $this.roll.setint_1($roll_l)
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Y: ')
        $stringBuffer.append_1($this.yaw.toString_0())
        $stringBuffer.append_1(' P: ')
        $stringBuffer.append_1($this.pitch.toString_0())
        $stringBuffer.append_1(' R: ')
        $stringBuffer.append_1($this.roll.toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


