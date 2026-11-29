# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class DamageableBaseBehavior : JObject {
    static [string] $jinterfaces = ' DamageableInterface '
    static [object] $instance = $null

    static DamageableBaseBehavior() {
        [DamageableBaseBehavior]::instance = [DamageableBaseBehavior]::new().jinit_DamageableBaseBehavior_0()
    }

    [void] initFields_DamageableBaseBehavior() {
    }

    [object] jinit_DamageableBaseBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_DamageableBaseBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [DamageableBaseBehavior]::instance
        return $null
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [void] damage_2($damage, $damageType) {
    }
    [object] getDamage_1($damageType) {
        return 6000
        return $null
    }
}


