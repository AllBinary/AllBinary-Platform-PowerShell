# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class DamageFloaters : Paintable {
    static [object] $SINGLETON = $null

    static DamageFloaters() {
        [DamageFloaters]::SINGLETON = [DamageFloaters]::new().jinit_DamageFloaters_0()
    }

    [void] initFields_DamageFloaters() {
    }

    [object] jinit_DamageFloaters_0() {
        $this.jinit_Paintable_0()
        $this.initFields_DamageFloaters()
        return $this
    }
    static [object] getInstance_0() {
        return [DamageFloaters]::SINGLETON
        return $null
    }
    [void] add_1($damage) {
    }
}


