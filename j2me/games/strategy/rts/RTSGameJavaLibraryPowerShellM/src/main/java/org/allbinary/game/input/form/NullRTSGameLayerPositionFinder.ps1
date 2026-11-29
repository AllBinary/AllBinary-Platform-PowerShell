# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class NullRTSGameLayerPositionFinder : JObject {
    static [string] $jinterfaces = ' LayerPositionFinderInterface '
    static [object] $instance = $null

    static NullRTSGameLayerPositionFinder() {
        [NullRTSGameLayerPositionFinder]::instance = [NullRTSGameLayerPositionFinder]::new().jinit_NullRTSGameLayerPositionFinder_0()
    }

    [void] initFields_NullRTSGameLayerPositionFinder() {
    }
    static [object] getInstance_0() {
        return [NullRTSGameLayerPositionFinder]::instance
        return $null
    }
    [object] jinit_NullRTSGameLayerPositionFinder_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullRTSGameLayerPositionFinder()
        return $this
    }
    [object] getLayerInterface_1($geographicMapCellPosition) {
        $layerInterface = [DropCellPositionHistory]::getInstance_0().getLayerInterface_1($geographicMapCellPosition)
        return $layerInterface
        return $null
    }
}


