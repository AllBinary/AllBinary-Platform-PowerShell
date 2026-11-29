# Generated Code Do Not Modify
# package org.allbinary.game.health

class Health : JObject {
    static [string] $jinterfaces = ' HealthInterface '
    [object] $health = 0
    [object] $maxHealth = 0
    [object] $healthListenerInterface = $null
    static [object] $NULL_HEALTH = $null
    static [object] $NAME = 'Health Resource'
    static [object] $HEALTH_LABEL = 'Health: '
    static [object] $MAX_HEALTH_LABEL = ' Max: '

    static Health() {
        [Health]::NULL_HEALTH = [Health]::new().jinit_Health_1(0)
    }

    [void] initFields_Health() {
        $this.healthListenerInterface = [NullHealthListener]::NULL_HEALTH_LISTENER
    }
    [object] jinit_Health_1($maxHealth_l) {
        $this.jinit_JObject_0()
        $this.initFields_Health()
        $this.setMaxHealth_1($maxHealth_l)
        $this.setHealth_1($maxHealth_l)
        return $this
    }
    [void] heal_1($ahealth) {
        $newHealth = [JR]::i32($this.getHealth_0() + $ahealth)
        if (($newHealth -gt $this.getMaxHealth_0())) {
            $this.setHealth_1($this.getMaxHealth_0())
        } else {
            $this.setHealth_1($newHealth)
        }
    }
    [void] healMax_0() {
        $this.setHealth_1($this.getMaxHealth_0())
    }
    [object] isDamaged_0() {
        if (($this.getHealth_0() -ne $this.getMaxHealth_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] damage_1($ahealth) {
        if (($ahealth -lt 0)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('******* Trying to heal when damaging. Damage: ')
            $stringBuffer.appendint_1($ahealth)
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $stringBuffer.append_1($this.toString_0())
            [ForcedLogUtil]::log_2($stringBuffer.toString_0(), $this)
            return
        }
        $health_l = [JR]::i32($this.getHealth_0() - $ahealth)
        $this.setHealth_1($health_l)
    }
    [object] isAlive_0() {
        if (($this.getHealth_0() -le 0)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] getMaxHealth_0() {
        return $this.maxHealth
        return $null
    }
    [void] setMaxHealth_1($maxHealth_l) {
        $this.maxHealth = $maxHealth_l
    }
    [void] setHealth_1($health_l) {
        if (($health_l -gt $this.getMaxHealth_0())) {
            $this.health = $this.getMaxHealth_0()
        } elseif (($health_l -lt 0)) {
            $this.health = 0
        } else {
            $this.health = $health_l
        }
        if ((-not [JR]::isNull($this.healthListenerInterface))) {
            $this.healthListenerInterface.onHealthChange_0()
        }
    }
    [object] getHealth_0() {
        return $this.health
        return $null
    }
    [void] addListener_1($healthGraphic) {
        $this.healthListenerInterface = $healthGraphic
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([Health]::HEALTH_LABEL)
        $stringBuffer.appendint_1($this.health)
        $stringBuffer.append_1([Health]::MAX_HEALTH_LABEL)
        $stringBuffer.appendint_1($this.maxHealth)
        return $stringBuffer.toString_0()
        return $null
    }
}


