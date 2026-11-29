# Generated Code Do Not Modify
# package org.allbinary.game.combat

class CombatBaseBehavior : JObject {
    [object] $damageableBaseBehavior = $null
    [object] $destroyableBaseBehavior = $null
    [object] $readyForExplosion = $false
    static [object] $NULL_COMBAT_BEHAVIOR = $null

    static CombatBaseBehavior() {
        [CombatBaseBehavior]::NULL_COMBAT_BEHAVIOR = [CombatBaseBehavior]::new().jinit_CombatBaseBehavior_2([DamageableBaseBehavior]::getInstance_0(), [DestroyableBaseBehavior]::getInstance_0())
    }

    [void] initFields_CombatBaseBehavior() {
    }
    [object] jinit_CombatBaseBehavior_2($damageableBaseBehavior_l, $destroyableBaseBehavior_l) {
        $this.jinit_JObject_0()
        $this.initFields_CombatBaseBehavior()
        $this.damageableBaseBehavior = $damageableBaseBehavior_l
        $this.destroyableBaseBehavior = $destroyableBaseBehavior_l
        return $this
    }
    [object] getDamageableBaseBehavior_0() {
        return $this.damageableBaseBehavior
        return $null
    }
    [object] getDestroyableBaseBehavior_0() {
        return $this.destroyableBaseBehavior
        return $null
    }
    [object] isReadyForExplosion_0() {
        return $this.readyForExplosion
        return $null
    }
    [void] setReadyForExplosion_1($readyForExplosion_l) {
        $this.readyForExplosion = $readyForExplosion_l
    }
}


