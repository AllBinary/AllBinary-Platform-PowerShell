# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickupLayerCircularStaticPool : AllBinaryLayerCircularPool {
    static [object] $SINGLETON = $null

    static PickupLayerCircularStaticPool() {
        [PickupLayerCircularStaticPool]::SINGLETON = [PickupLayerCircularStaticPool]::new().jinit_PickupLayerCircularStaticPool_0()
    }

    [void] initFields_PickupLayerCircularStaticPool() {
    }
    [object] jinit_PickupLayerCircularStaticPool_0() {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_PickupLayerCircularStaticPool()
        return $this
    }
    static [object] getInstance_0() {
        return [PickupLayerCircularStaticPool]::SINGLETON
        return $null
    }
    [object] getInstanceXYZ_4($pickedUpLayerInterfaceFactoryInterface, $x, $y, $z) {
        $pickupLayer = $this.getNextInstance_0()
        $pickupLayer.initXYZ_3($x, $y, $z)
        $pickupLayer.init_2($pickedUpLayerInterfaceFactoryInterface, $pickedUpLayerInterfaceFactoryInterface.getAnimationInterface_0())
        return $pickupLayer
        return $null
    }
}


