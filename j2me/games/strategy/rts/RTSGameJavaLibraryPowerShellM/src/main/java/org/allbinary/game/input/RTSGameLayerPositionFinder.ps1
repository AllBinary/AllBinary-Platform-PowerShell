# Generated Code Do Not Modify
# package org.allbinary.game.input

class RTSGameLayerPositionFinder : JObject {
    static [string] $jinterfaces = ' LayerPositionFinderInterface '
    static [object] $instance = $null

    static RTSGameLayerPositionFinder() {
        [RTSGameLayerPositionFinder]::instance = [RTSGameLayerPositionFinder]::new().jinit_RTSGameLayerPositionFinder_0()
    }

    [void] initFields_RTSGameLayerPositionFinder() {
    }
    static [object] getInstance_0() {
        return [RTSGameLayerPositionFinder]::instance
        return $null
    }
    [object] jinit_RTSGameLayerPositionFinder_0() {
        $this.jinit_JObject_0()
        $this.initFields_RTSGameLayerPositionFinder()
        return $this
    }
    [object] getLayerInterface_1($geographicMapCellPosition) {
        return [DropCellPositionHistory]::getInstance_0().getLayerInterface_1($geographicMapCellPosition)
        return $null
    }
}


