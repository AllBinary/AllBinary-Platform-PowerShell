# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology

class DamageTechnology : JObject {
    static [string] $jinterfaces = ' RTSInterface '
    [object] $level = 0
    [object] $maxLevel = 0

    [void] initFields_DamageTechnology() {
    }
    [object] jinit_DamageTechnology_1($maxLevel_l) {
        $this.jinit_JObject_0()
        $this.initFields_DamageTechnology()
        $this.maxLevel = $maxLevel_l
        return $this
    }
    [object] isCompleted_0() {
        return $false
        return $null
    }
    [object] getPercentComplete_0() {
        return 0
        return $null
    }
    [object] getLevel_0() {
        return $this.level
        return $null
    }
    [object] getMaxLevel_0() {
        return $this.maxLevel
        return $null
    }
    [object] getCost_0() {
        return 0
        return $null
    }
    [void] downgrade_0() {
    }
    [object] getDowngradeCost_0() {
        return 0
        return $null
    }
    [object] isDowngradeable_0() {
        return $false
        return $null
    }
    [object] getUpgradeCost_0() {
        return [JR]::imul(([JR]::imul($this.getLevel_0(), $this.getLevel_0())), 1000)
        return $null
    }
    [object] isUpgradeable_0() {
        if (($this.getLevel_0() -lt $this.getMaxLevel_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] upgrade_0() {
        $this.level++
        $unitTechnologySingletonFactory = [UnitTechnologySingletonFactory]::getInstance_0()
        $unitTechnologySingletonFactory.setDamage_1([JR]::i32($unitTechnologySingletonFactory.getDamage_0() + ([JR]::imul($this.getLevel_0(), 100))))
    }
    [object] isSelfUpgradeable_0() {
        return $false
        return $null
    }
}


