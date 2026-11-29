# Generated Code Do Not Modify
# package org.allbinary.game.tracking

class TrackingEventCircularStaticPool : JObject {
    [object] $EVENT_POOL = $null
    static [object] $instance = $null

    static TrackingEventCircularStaticPool() {
        [TrackingEventCircularStaticPool]::instance = [TrackingEventCircularStaticPool]::new().jinit_TrackingEventCircularStaticPool_0()
    }

    [void] initFields_TrackingEventCircularStaticPool() {
        $this.EVENT_POOL = [AllBinaryEventCircularPool]::new().jinit_AllBinaryEventCircularPool_1(20)
    }

    [object] jinit_TrackingEventCircularStaticPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_TrackingEventCircularStaticPool()
        return $this
    }
    static [object] getInstance_0() {
        return [TrackingEventCircularStaticPool]::instance
        return $null
    }
    [void] init_0() {
        $this.EVENT_POOL.initAllBinaryEventCircularPool_1([TrackingEventFactory]::new().jinit_TrackingEventFactory_0())
    }
    [object] getNextInstance_1($layerInterface) {
        $trackingEvent = $this.EVENT_POOL.getNextInstance_0()
        $trackingEvent.setLayerInterfaceForCircularStaticPool_1($layerInterface)
        return $trackingEvent
        return $null
    }
}


