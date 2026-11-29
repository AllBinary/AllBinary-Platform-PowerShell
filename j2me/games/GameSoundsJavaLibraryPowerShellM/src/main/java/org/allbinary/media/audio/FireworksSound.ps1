# Generated Code Do Not Modify
# package org.allbinary.media.audio

class FireworksSound : CompositeSound {
    static [object] $soundInterface = $null

    static FireworksSound() {
        [FireworksSound]::soundInterface = [FireworksSound]::new().jinit_FireworksSound_0()
    }

    [void] initFields_FireworksSound() {
    }
    [object] jinit_FireworksSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/fireworks.wav')
        $this.initFields_FireworksSound()
        return $this
    }
    static [object] getInstance_0() {
        return [FireworksSound]::soundInterface
        return $null
    }
}


