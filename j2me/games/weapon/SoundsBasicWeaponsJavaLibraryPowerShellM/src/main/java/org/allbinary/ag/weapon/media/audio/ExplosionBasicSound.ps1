# Generated Code Do Not Modify
# package org.allbinary.ag.weapon.media.audio

class ExplosionBasicSound : CompositeSound {
    static [object] $soundInterface = $null

    static ExplosionBasicSound() {
        [ExplosionBasicSound]::soundInterface = [ExplosionBasicSound]::new().jinit_ExplosionBasicSound_0()
    }

    [void] initFields_ExplosionBasicSound() {
    }
    [object] jinit_ExplosionBasicSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/explosion.wav')
        $this.initFields_ExplosionBasicSound()
        return $this
    }
    static [object] getInstance_0() {
        return [ExplosionBasicSound]::soundInterface
        return $null
    }
}


