# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health

class HealthResources : JObject {
    [object] $RESOURCE = $null
    static [object] $SINGLETON = $null

    static HealthResources() {
        [HealthResources]::SINGLETON = [HealthResources]::new().jinit_HealthResources_0()
    }

    [void] initFields_HealthResources() {
        $this.RESOURCE = 'health_drop_20_by_20.png'
    }
    [object] jinit_HealthResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_HealthResources()
        return $this
    }
    static [object] getInstance_0() {
        return [HealthResources]::SINGLETON
        return $null
    }
}


