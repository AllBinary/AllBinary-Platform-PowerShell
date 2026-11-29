# Generated Code Do Not Modify
# package org.allbinary.game.score

class Scoreable : JObject {
    static [string] $jinterfaces = ' ScoreableInterface '
    [object] $points = 0
    static [object] $ID = $null

    static Scoreable() {
        [Scoreable]::ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(3)
    }

    [void] initFields_Scoreable() {
    }
    [object] jinit_Scoreable_1($points_l) {
        $this.jinit_JObject_0()
        $this.initFields_Scoreable()
        $this.points = $points_l
        return $this
    }
    [void] addPoints_1($points_l) {
        $this.points = [JR]::i32($this.points + $points_l)
    }
    [void] removePoints_1($points_l) {
        $this.points = [JR]::i32($this.points - $points_l)
    }
    [void] setPoints_1($points_l) {
        $this.points = $points_l
    }
    [object] getPoints_0() {
        return $this.points
        return $null
    }
}


