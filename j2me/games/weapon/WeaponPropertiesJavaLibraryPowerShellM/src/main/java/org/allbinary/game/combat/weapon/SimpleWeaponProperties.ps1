# Generated Code Do Not Modify
# package org.allbinary.game.combat.weapon

class SimpleWeaponProperties : JObject {
    [object] $damage = 0
    [object] $dissipation = 0
    [object] $range = 0

    [void] initFields_SimpleWeaponProperties() {
    }

    [object] jinit_SimpleWeaponProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_SimpleWeaponProperties()
        return $this
    }
    [void] set_1($simpleWeaponProperties) {
        $this.setDamage_1($simpleWeaponProperties.getDamage_0())
        $this.setDissipation_1($simpleWeaponProperties.getDissipation_0())
        $this.setRange_1($simpleWeaponProperties.getRange_0())
    }
    [void] setDamage_1($damage_l) {
        $this.damage = $damage_l
    }
    [object] getDamage_0() {
        return $this.damage
        return $null
    }
    [void] setDissipation_1($dissipation_l) {
        $this.dissipation = $dissipation_l
    }
    [object] getDissipation_0() {
        return $this.dissipation
        return $null
    }
    [object] getRange_0() {
        return $this.range
        return $null
    }
    [void] setRange_1($range_l) {
        $this.range = $range_l
    }
}


