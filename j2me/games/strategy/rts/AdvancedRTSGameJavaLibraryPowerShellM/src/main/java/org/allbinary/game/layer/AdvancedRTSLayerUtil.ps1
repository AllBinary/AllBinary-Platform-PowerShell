# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AdvancedRTSLayerUtil : JObject {
    static [object] $instance = $null

    static AdvancedRTSLayerUtil() {
        [AdvancedRTSLayerUtil]::instance = [AdvancedRTSLayerUtil]::new().jinit_AdvancedRTSLayerUtil_0()
    }

    [void] initFields_AdvancedRTSLayerUtil() {
    }

    [object] jinit_AdvancedRTSLayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvancedRTSLayerUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AdvancedRTSLayerUtil]::instance
        return $null
    }
    [object] createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap) {
        $hashtable = [RTSLayerUtil]::getInstance_0().createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap)
        $hashtable.put_2([WorkWaypoint]::ID, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(50))
        return $hashtable
        return $null
    }
}


