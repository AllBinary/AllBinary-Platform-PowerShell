# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event

class DestroyEventCircularStaticPool : JObject {
    [object] $EVENT_POOL = $null
    static [object] $instance = $null

    static DestroyEventCircularStaticPool() {
        [DestroyEventCircularStaticPool]::instance = [DestroyEventCircularStaticPool]::new().jinit_DestroyEventCircularStaticPool_0()
    }

    [void] initFields_DestroyEventCircularStaticPool() {
        $this.EVENT_POOL = [AllBinaryEventCircularPool]::new().jinit_AllBinaryEventCircularPool_1(20)
    }
    static [object] getInstance_0() {
        return [DestroyEventCircularStaticPool]::instance
        return $null
    }
    [object] jinit_DestroyEventCircularStaticPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_DestroyEventCircularStaticPool()
        return $this
    }
    [void] init_1($combatGameCanvas) {
        $this.EVENT_POOL.initAllBinaryEventCircularPool_1([DestroyEventFactory]::new().jinit_DestroyEventFactory_1($combatGameCanvas))
    }
    [object] getInstanceForLayer_1($layerInterface) {
        $destroyedEvent = $this.EVENT_POOL.getNextInstance_0()
        $destroyedEvent.setLayerInterfaceForCircularStaticPool_1($layerInterface)
        return $destroyedEvent
        return $null
    }
}


