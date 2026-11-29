# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class RaceTrackPickupLayer : PickupLayer {
    [object] $viewPositionEventHandler = $null
    static [object] $NAME = 'RaceTrackPickupLayer'

    [void] initFields_RaceTrackPickupLayer() {
        $this.viewPositionEventHandler = [ViewPositionEventHandler]::getInstance_0()
    }
    [object] jinit_RaceTrackPickupLayer_0() {
        $this.jinit_PickupLayer_7([RaceTrackPickupLayer]::NAME, [RemoteInfo]::REMOTE_INFO, 0, [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY, [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0), [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [TileLayerPositionIntoViewPosition]::new().jinit_TileLayerPositionIntoViewPosition_0())
        $this.initFields_RaceTrackPickupLayer()
        return $this
    }
    [void] setTiledLayer_1($tiledLayer) {
        $viewPosition = $this.getViewPosition_0()
        $viewPosition.setTiledLayer_1($tiledLayer)
        $this.viewPositionEventHandler.addListener_1($this)
    }
    [void] setDestroyed_1($destroyed_l) {
        ([PickupLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            $this.viewPositionEventHandler.removeListener_1($this)
        }
    }
}


