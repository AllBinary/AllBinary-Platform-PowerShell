# Generated Code Do Not Modify
# package org.allbinary.media.audio

class NoSound : Sound {
    static [object] $instance = $null

    static NoSound() {
        [NoSound]::instance = [NoSound]::new().jinit_NoSound_0()
    }

    [void] initFields_NoSound() {
    }
    static [object] getInstance_0() {
        return [NoSound]::instance
        return $null
    }
    [object] jinit_NoSound_0() {
        $this.jinit_Sound_1([StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_NoSound()
        $this.setPlayerP_1([NoPlayer]::NO_PLAYER)
        return $this
    }
}


