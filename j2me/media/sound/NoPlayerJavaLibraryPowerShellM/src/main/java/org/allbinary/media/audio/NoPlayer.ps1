# Generated Code Do Not Modify
# package org.allbinary.media.audio

class NoPlayer : BasicPlayer {
    static [object] $NO_PLAYER = $null

    static NoPlayer() {
        [NoPlayer]::NO_PLAYER = [NoPlayer]::new().jinit_NoPlayer_0()
    }

    [void] initFields_NoPlayer() {
    }
    [object] jinit_NoPlayer_0() {
        $this.jinit_BasicPlayer_0()
        $this.initFields_NoPlayer()
        return $this
    }
    [void] close_0() {
    }
    [object] getContentType_0() {
        return [StringUtil]::getInstance_0().NULL_STRING
        return $null
    }
    [object] getControl_1($controlType) {
        return [NullControl]::new().jinit_NullControl_0()
        return $null
    }
    [object] getControls_0() {
        return [object[]]::new(0)
        return $null
    }
}


