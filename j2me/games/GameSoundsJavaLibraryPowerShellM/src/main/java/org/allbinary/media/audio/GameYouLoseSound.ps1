# Generated Code Do Not Modify
# package org.allbinary.media.audio

class GameYouLoseSound : CompositeSound {
    static [object] $soundInterface = $null

    static GameYouLoseSound() {
        [GameYouLoseSound]::soundInterface = [GameYouLoseSound]::new().jinit_GameYouLoseSound_0()
    }

    [void] initFields_GameYouLoseSound() {
    }
    [object] jinit_GameYouLoseSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/youlose.wav')
        $this.initFields_GameYouLoseSound()
        return $this
    }
    static [object] getInstance_0() {
        return [GameYouLoseSound]::soundInterface
        return $null
    }
}


