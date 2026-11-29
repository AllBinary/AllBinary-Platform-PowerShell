# Generated Code Do Not Modify
# package org.allbinary.media.audio

class SelectBuildingSound : CompositeSound {
    static [object] $soundInterface = $null

    static SelectBuildingSound() {
        [SelectBuildingSound]::soundInterface = [SelectBuildingSound]::new().jinit_SelectBuildingSound_0()
    }

    [void] initFields_SelectBuildingSound() {
    }
    [object] jinit_SelectBuildingSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/select_building.wav')
        $this.initFields_SelectBuildingSound()
        return $this
    }
    static [object] getInstance_0() {
        return [SelectBuildingSound]::soundInterface
        return $null
    }
}


