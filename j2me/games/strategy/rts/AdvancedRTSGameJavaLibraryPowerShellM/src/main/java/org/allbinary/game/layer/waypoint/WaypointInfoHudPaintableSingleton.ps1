# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointInfoHudPaintableSingleton : JObject {
    static [object] $instance = $null

    static WaypointInfoHudPaintableSingleton() {
        [WaypointInfoHudPaintableSingleton]::instance = [WaypointInfoHudPaintable]::new().jinit_WaypointInfoHudPaintable_0()
    }

    [void] initFields_WaypointInfoHudPaintableSingleton() {
    }

    [object] jinit_WaypointInfoHudPaintableSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_WaypointInfoHudPaintableSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [WaypointInfoHudPaintableSingleton]::instance
        return $null
    }
}


