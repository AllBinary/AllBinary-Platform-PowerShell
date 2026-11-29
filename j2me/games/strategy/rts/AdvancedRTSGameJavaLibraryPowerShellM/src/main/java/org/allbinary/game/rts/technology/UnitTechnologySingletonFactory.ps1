# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology

class UnitTechnologySingletonFactory : JObject {
    [object] $damage = 0
    [object] $health = 0
    [object] $reload = 0
    [object] $repair = 0
    [object] $speed = 0
    static [object] $instance = $null

    static UnitTechnologySingletonFactory() {
        [UnitTechnologySingletonFactory]::instance = [UnitTechnologySingletonFactory]::new().jinit_UnitTechnologySingletonFactory_0()
    }

    [void] initFields_UnitTechnologySingletonFactory() {
    }
    static [object] getInstance_0() {
        return [UnitTechnologySingletonFactory]::instance
        return $null
    }
    [object] jinit_UnitTechnologySingletonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UnitTechnologySingletonFactory()
        return $this
    }
    [void] init_0() {
        $this.setDamage_1(0)
        $this.setHealth_1(0)
        $this.setReload_1(0)
        $this.setRepair_1(0)
        $this.setSpeed_1(0)
    }
    [object] getDamage_0() {
        return $this.damage
        return $null
    }
    [void] setDamage_1($damage_l) {
        $this.damage = $damage_l
    }
    [object] getHealth_0() {
        return $this.health
        return $null
    }
    [void] setHealth_1($health_l) {
        $this.health = $health_l
    }
    [object] getReload_0() {
        return $this.reload
        return $null
    }
    [void] setReload_1($reload_l) {
        $this.reload = $reload_l
    }
    [object] getRepair_0() {
        return $this.repair
        return $null
    }
    [void] setRepair_1($repair_l) {
        $this.repair = $repair_l
    }
    [object] getSpeed_0() {
        return $this.speed
        return $null
    }
    [void] setSpeed_1($speed_l) {
        $this.speed = $speed_l
    }
}


