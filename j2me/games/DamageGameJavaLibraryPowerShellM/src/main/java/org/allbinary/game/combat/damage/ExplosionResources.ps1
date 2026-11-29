# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class ExplosionResources : JObject {
    [object] $EXPLOSION_90_RESOURCE = $null
    [object] $EXPLOSION_60_RESOURCE = $null
    [object] $HALF_EXPLOSION_RESOURCE = $null
    [object] $THIRD_EXPLOSION_RESOURCE = $null
    static [object] $instance = $null

    static ExplosionResources() {
        [ExplosionResources]::instance = [ExplosionResources]::new().jinit_ExplosionResources_0()
    }

    [void] initFields_ExplosionResources() {
        $this.EXPLOSION_90_RESOURCE = '/explosion_sprite_90_by_90.png'
        $this.EXPLOSION_60_RESOURCE = '/explosion_sprite_60_by_60.png'
        $this.HALF_EXPLOSION_RESOURCE = '/explosion_sprite_30_by_30.png'
        $this.THIRD_EXPLOSION_RESOURCE = '/explosion_sprite_15_by_15.png'
    }
    static [object] getInstance_0() {
        return [ExplosionResources]::instance
        return $null
    }
    [object] jinit_ExplosionResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_ExplosionResources()
        return $this
    }
}


