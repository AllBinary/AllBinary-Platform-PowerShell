# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud

class LapInfo : JObject {
    [object] $numberOfLaps = 0
    [object] $totalLaps = 0
    static [object] $NULL_LAP_INFO = $null

    static LapInfo() {
        [LapInfo]::NULL_LAP_INFO = [LapInfo]::new().jinit_LapInfo_1([JR]::i32(-1))
    }

    [void] initFields_LapInfo() {
    }
    [object] jinit_LapInfo_1($totalLaps_l) {
        $this.jinit_JObject_0()
        $this.initFields_LapInfo()
        $this.totalLaps = $totalLaps_l
        $this.numberOfLaps = 1
        return $this
    }
    [void] add_0() {
        $this.numberOfLaps++
    }
    [object] getCurrentLap_0() {
        return $this.numberOfLaps
        return $null
    }
    [object] getTotalLaps_0() {
        return $this.totalLaps
        return $null
    }
    [object] isDone_0() {
        if (($this.numberOfLaps -ge $this.totalLaps)) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('isDone: ')
        $stringBuffer.appendboolean_1($this.isDone_0())
        $stringBuffer.append_1(' CurrentLap: ')
        $stringBuffer.appendint_1($this.getCurrentLap_0())
        $stringBuffer.append_1(' Total Laps: ')
        $stringBuffer.appendint_1($this.getTotalLaps_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


