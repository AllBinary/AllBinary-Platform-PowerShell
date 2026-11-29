# Generated Code Do Not Modify
# package org.allbinary.media.audio

class SelectSound : CompositeSound {
    static [object] $soundInterface = $null

    static SelectSound() {
        [SelectSound]::soundInterface = [SelectSound]::new().jinit_SelectSound_0()
    }

    [void] initFields_SelectSound() {
    }
    [object] jinit_SelectSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/select.wav')
        $this.initFields_SelectSound()
        return $this
    }
    static [object] getInstance_0() {
        return [SelectSound]::soundInterface
        return $null
    }
}


