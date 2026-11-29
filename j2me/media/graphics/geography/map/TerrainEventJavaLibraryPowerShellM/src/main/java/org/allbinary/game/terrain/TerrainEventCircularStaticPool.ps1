# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class TerrainEventCircularStaticPool : JObject {
    [object] $EVENT_POOL = $null
    static [object] $instance = $null

    static TerrainEventCircularStaticPool() {
        [TerrainEventCircularStaticPool]::instance = [TerrainEventCircularStaticPool]::new().jinit_TerrainEventCircularStaticPool_0()
    }

    [void] initFields_TerrainEventCircularStaticPool() {
        $this.EVENT_POOL = [AllBinaryEventCircularPool]::new().jinit_AllBinaryEventCircularPool_1(20)
    }

    [object] jinit_TerrainEventCircularStaticPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_TerrainEventCircularStaticPool()
        return $this
    }
    static [object] getInstance_0() {
        return [TerrainEventCircularStaticPool]::instance
        return $null
    }
    [void] init_0() {
        $this.EVENT_POOL.initAllBinaryEventCircularPool_1([TerrainEventFactory]::new().jinit_TerrainEventFactory_0())
    }
    [object] getNext_1($basicTerrainInfo) {
        $trackingEvent = $this.EVENT_POOL.getNextInstance_0()
        $trackingEvent.setBasicTerrainInfoForCircularStaticPool_1($basicTerrainInfo)
        return $trackingEvent
        return $null
    }
}


