# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life

class LifeResources : JObject {
    [object] $RESOURCE = $null
    static [object] $SINGLETON = $null

    static LifeResources() {
        [LifeResources]::SINGLETON = [LifeResources]::new().jinit_LifeResources_0()
    }

    [void] initFields_LifeResources() {
        $this.RESOURCE = 'life_drop_20_by_20.png'
    }
    [object] jinit_LifeResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_LifeResources()
        return $this
    }
    static [object] getInstance_0() {
        return [LifeResources]::SINGLETON
        return $null
    }
}


