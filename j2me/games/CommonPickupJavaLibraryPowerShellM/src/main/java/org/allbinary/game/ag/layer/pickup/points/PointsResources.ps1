# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points

class PointsResources : JObject {
    [object] $RESOURCE = $null
    [object] $RESOURCE_2 = $null
    [object] $RESOURCE_3 = $null
    [object] $RESOURCE_4 = $null
    static [object] $SINGLETON = $null

    static PointsResources() {
        [PointsResources]::SINGLETON = [PointsResources]::new().jinit_PointsResources_0()
    }

    [void] initFields_PointsResources() {
        $this.RESOURCE = 'points_drop_20_by_20.png'
        $this.RESOURCE_2 = 'points_2_drop_20_by_20.png'
        $this.RESOURCE_3 = 'points_3_drop_20_by_20.png'
        $this.RESOURCE_4 = 'points_4_drop_20_by_20.png'
    }
    [object] jinit_PointsResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointsResources()
        return $this
    }
    static [object] getInstance_0() {
        return [PointsResources]::SINGLETON
        return $null
    }
}


