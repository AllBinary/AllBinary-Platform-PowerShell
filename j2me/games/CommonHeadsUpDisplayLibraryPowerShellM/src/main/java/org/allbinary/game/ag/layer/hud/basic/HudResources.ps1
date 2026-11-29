# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic

class HudResources : JObject {
    [object] $RESOURCE_LIFE = $null
    [object] $RESOURCE_HEALTH = $null
    static [object] $instance = $null

    static HudResources() {
        [HudResources]::instance = [HudResources]::new().jinit_HudResources_0()
    }

    [void] initFields_HudResources() {
        $this.RESOURCE_LIFE = '/hud_life_10_by_10.png'
        $this.RESOURCE_HEALTH = '/hud_health_10_by_10.png'
    }
    static [object] getInstance_0() {
        return [HudResources]::instance
        return $null
    }
    [object] jinit_HudResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_HudResources()
        return $this
    }
}


