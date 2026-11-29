# Generated Code Do Not Modify
# package org.allbinary.media.audio

class GameBeginSound : CompositeSound {
    static [object] $soundInterface = $null

    static GameBeginSound() {
        [GameBeginSound]::soundInterface = [GameBeginSound]::new().jinit_GameBeginSound_0()
    }

    [void] initFields_GameBeginSound() {
    }
    [object] jinit_GameBeginSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/begin.wav')
        $this.initFields_GameBeginSound()
        return $this
    }
    static [object] getInstance_0() {
        return [GameBeginSound]::soundInterface
        return $null
    }
}


