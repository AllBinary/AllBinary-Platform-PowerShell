# Generated Code Do Not Modify
# package org.allbinary.media.audio

class GameYouWinSound : CompositeSound {
    static [object] $soundInterface = $null

    static GameYouWinSound() {
        [GameYouWinSound]::soundInterface = [GameYouWinSound]::new().jinit_GameYouWinSound_0()
    }

    [void] initFields_GameYouWinSound() {
    }
    [object] jinit_GameYouWinSound_0() {
        $this.jinit_CompositeSound_1('resource:/wav/youwin.wav')
        $this.initFields_GameYouWinSound()
        return $this
    }
    static [object] getInstance_0() {
        return [GameYouWinSound]::soundInterface
        return $null
    }
}


