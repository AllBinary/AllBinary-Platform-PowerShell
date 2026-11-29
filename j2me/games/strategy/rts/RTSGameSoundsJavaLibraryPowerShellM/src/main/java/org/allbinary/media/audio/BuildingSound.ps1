# Generated Code Do Not Modify
# package org.allbinary.media.audio

class BuildingSound : CompositeSound {
    static [object] $soundInterface = $null

    static BuildingSound() {
        [BuildingSound]::soundInterface = [BuildingSound]::new().jinit_BuildingSound_0()
    }

    [void] initFields_BuildingSound() {
    }
    [object] jinit_BuildingSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/building.wav')
        $this.initFields_BuildingSound()
        return $this
    }
    static [object] getInstance_0() {
        return [BuildingSound]::soundInterface
        return $null
    }
}


