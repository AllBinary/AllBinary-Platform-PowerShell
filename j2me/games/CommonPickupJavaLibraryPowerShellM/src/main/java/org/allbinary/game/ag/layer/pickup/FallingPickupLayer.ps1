# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup

class FallingPickupLayer : PickupLayer {
    static [string] $jinterfaces = ' TickableInterface '
    static [object] $NAME = 'FallingPickupLayer'

    [void] initFields_FallingPickupLayer() {
    }
    [object] jinit_FallingPickupLayer_1($remoteInfo_l) {
        $this.jinit_PickupLayer_7([FallingPickupLayer]::NAME, $remoteInfo_l, 0, [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY, [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0), [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [ViewPosition]::getInstanceD_0())
        $this.initFields_FallingPickupLayer()
        return $this
    }
    [void] processTick_1($allBinaryLayerManager) {
        $this.setPosition_3($this.x, ($this.y + 1), $this.z)
    }
    [object] implmentsTickableInterface_0() {
        return $true
        return $null
    }
}


