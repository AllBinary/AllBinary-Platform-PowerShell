# Generated Code Do Not Modify
# package org.allbinary.game.layer

class Aggression : JObject {
    [object] $ram = $null
    [object] $projectile = $null
    [object] $drops = $null

    [void] initFields_Aggression() {
        $this.ram = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
        $this.projectile = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
        $this.drops = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
    }
    [object] jinit_Aggression_3($ram_l, $projectile_l, $drops_l) {
        $this.jinit_JObject_0()
        $this.initFields_Aggression()
        $this.setRam_1($ram_l)
        $this.setProjectile_1($projectile_l)
        $this.setDrops_1($drops_l)
        return $this
    }
    [object] getRam_0() {
        return $this.ram
        return $null
    }
    [void] setRam_1($ram_l) {
        $this.ram = $ram_l
    }
    [object] getProjectile_0() {
        return $this.projectile
        return $null
    }
    [void] setProjectile_1($projectile_l) {
        $this.projectile = $projectile_l
    }
    [object] getDrops_0() {
        return $this.drops
        return $null
    }
    [void] setDrops_1($drops_l) {
        $this.drops = $drops_l
    }
}


