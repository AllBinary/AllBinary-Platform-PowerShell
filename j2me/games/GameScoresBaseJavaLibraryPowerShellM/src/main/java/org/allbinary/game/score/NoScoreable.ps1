# Generated Code Do Not Modify
# package org.allbinary.game.score

class NoScoreable : Scoreable {
    static [object] $SINGLETON = $null

    static NoScoreable() {
        [NoScoreable]::SINGLETON = [NoScoreable]::new().jinit_NoScoreable_0()
    }

    [void] initFields_NoScoreable() {
    }
    static [object] getInstance_0() {
        return [NoScoreable]::SINGLETON
        return $null
    }
    [object] jinit_NoScoreable_0() {
        $this.jinit_Scoreable_1(0)
        $this.initFields_NoScoreable()
        return $this
    }
    [void] addPoints_1($points_l) {
    }
    [void] removePoints_1($points_l) {
    }
}


