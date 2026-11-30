# Generated Code Do Not Modify
# package org.allbinary.game.ag.life

class Life : JObject {
    static [string] $jinterfaces = ' LifeInterface '
    [object] $lives = 0
    [object] $startLives = 0
    [object] $maxlives = 0
    static [object] $NO_LIFE = $null

    static Life() {
        [Life]::NO_LIFE = [Life]::createLife_0()
    }

    [void] initFields_Life() {
    }
    static [object] createLife_0() {
        try {
            return [Life]::new().jinit_Life_2([JR]::i16(0), [JR]::i16(0))
        } catch {
            $jcaughtN65752 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN65752, [Exception])) {
                $e = $jcaughtN65752
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN65752
            }
        }
        return $null
    }
    [object] jinit_Life_2($lives_l, $maxlives_l) {
        $this.jinit_JObject_0()
        $this.initFields_Life()
        $this.maxlives = $maxlives_l
        if (($lives_l -gt $this.maxlives)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('To Many Lives'))
        }
        $this.lives = $lives_l
        $this.startLives = $lives_l
        return $this
    }
    [object] get_0() {
        return $this.lives
        return $null
    }
    [void] set_1($lives_l) {
        $this.lives = $lives_l
    }
    [void] reset_0() {
        $this.lives = $this.startLives
    }
    [void] add_1($lives_l) {
        if ((-not $this.reachedLimit_0())) {
            if (([JR]::i32($this.lives + $lives_l) -le $this.getMaxlives_0())) {
                $this.lives = [JR]::i16(([JR]::i32($this.lives + $lives_l)))
            } else {
                $this.lives = $this.getMaxlives_0()
            }
        }
    }
    [object] isAlive_0() {
        if (($this.lives -le 0)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] getMaxlives_0() {
        return $this.maxlives
        return $null
    }
    [object] reachedLimit_0() {
        if ((($this.lives -gt $this.maxlives) -or ($this.lives -lt 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] deaths_1($lives_l) {
        if ((-not $this.reachedLimit_0())) {
            if (([JR]::i32($this.lives - $lives_l) -ge 0)) {
                $this.lives = [JR]::i16(([JR]::i32($this.lives - $lives_l)))
            } else {
                $this.lives = 0
            }
        }
    }
    [object] getStartLives_0() {
        return $this.startLives
        return $null
    }
    [void] setStartLives_1($startLives_l) {
        $this.startLives = $startLives_l
    }
}


