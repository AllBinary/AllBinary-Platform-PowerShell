# Generated Code Do Not Modify
# package org.allbinary.ag.weapon.media.audio

class DropWeaponSound : CompositeSound {
    static [object] $soundInterface = $null

    static DropWeaponSound() {
        [DropWeaponSound]::soundInterface = [DropWeaponSound]::new().jinit_DropWeaponSound_0()
    }

    [void] initFields_DropWeaponSound() {
    }
    [object] jinit_DropWeaponSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/mine.wav')
        $this.initFields_DropWeaponSound()
        return $this
    }
    static [object] getInstance_0() {
        return [DropWeaponSound]::soundInterface
        return $null
    }
}


