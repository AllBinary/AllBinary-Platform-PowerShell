# Generated Code Do Not Modify
# package org.allbinary.game.tracking

class GenericTrackingLayerCircularStaticPool : AllBinaryLayerCircularPool {
    static [object] $SINGLETON = $null

    static GenericTrackingLayerCircularStaticPool() {
        [GenericTrackingLayerCircularStaticPool]::SINGLETON = [GenericTrackingLayerCircularStaticPool]::new().jinit_GenericTrackingLayerCircularStaticPool_0()
    }

    [void] initFields_GenericTrackingLayerCircularStaticPool() {
    }
    [object] jinit_GenericTrackingLayerCircularStaticPool_0() {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_GenericTrackingLayerCircularStaticPool()
        return $this
    }
    static [object] getInstance_0() {
        return [GenericTrackingLayerCircularStaticPool]::SINGLETON
        return $null
    }
}


