# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

class ResourceWaypointLayer : WaypointLayer {

    [void] initFields_ResourceWaypointLayer() {
    }
    [object] jinit_ResourceWaypointLayer_10($remoteInfo_l, $parentLayer_l, $groupInterface, $rootName_l, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) {
        $this.jinit_WaypointLayer_10($remoteInfo_l, $parentLayer_l, $groupInterface, $rootName_l, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y)
        $this.initFields_ResourceWaypointLayer()
        return $this
    }
    [object] createHudPaintable_0() {
        $rtsLayerHudPaintable = [GeologicalResourceInfoHudPaintableSingleton]::getInstance_0()
        $rtsLayerHudPaintable.setBasicColorP_1($this.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        $rtsLayerHudPaintable.setRtsLayer_1($this)
        return $rtsLayerHudPaintable
        return $null
    }
    [object] getHudPaintable_0() {
        $rtsLayerHudPaintable = [GeologicalResourceInfoHudPaintableSingleton]::getInstance_0()
        return $rtsLayerHudPaintable
        return $null
    }
}


