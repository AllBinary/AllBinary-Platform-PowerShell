# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class VisualWaypointLayer : WaypointLayer {

    [void] initFields_VisualWaypointLayer() {
    }
    [object] jinit_VisualWaypointLayer_10($remoteInfo_l, $parentLayer_l, $groupInterface, $rootName_l, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) {
        $this.jinit_WaypointLayer_10($remoteInfo_l, $parentLayer_l, $groupInterface, $rootName_l, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y)
        $this.initFields_VisualWaypointLayer()
        return $this
    }
    [object] createHudPaintable_0() {
        $rtsLayerHudPaintable = [WaypointInfoHudPaintableSingleton]::getInstance_0()
        $rtsLayerHudPaintable.setBasicColorP_1($this.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        $rtsLayerHudPaintable.setRtsLayer_1($this)
        return $rtsLayerHudPaintable
        return $null
    }
    [object] getHudPaintable_0() {
        $rtsLayerHudPaintable = [WaypointInfoHudPaintableSingleton]::getInstance_0()
        return $rtsLayerHudPaintable
        return $null
    }
}


