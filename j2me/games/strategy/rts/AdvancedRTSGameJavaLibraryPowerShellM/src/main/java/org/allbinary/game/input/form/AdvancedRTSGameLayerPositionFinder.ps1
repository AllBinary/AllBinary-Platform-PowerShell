# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class AdvancedRTSGameLayerPositionFinder : JObject {
    static [string] $jinterfaces = ' LayerPositionFinderInterface '
    static [object] $instance = $null

    static AdvancedRTSGameLayerPositionFinder() {
        [AdvancedRTSGameLayerPositionFinder]::instance = [AdvancedRTSGameLayerPositionFinder]::new().jinit_AdvancedRTSGameLayerPositionFinder_0()
    }

    [void] initFields_AdvancedRTSGameLayerPositionFinder() {
    }
    static [object] getInstance_0() {
        return [AdvancedRTSGameLayerPositionFinder]::instance
        return $null
    }
    [object] jinit_AdvancedRTSGameLayerPositionFinder_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvancedRTSGameLayerPositionFinder()
        return $this
    }
    [object] getLayerInterface_1($geographicMapCellPosition) {
        $layerInterface = [DropCellPositionHistory]::getInstance_0().getLayerInterface_1($geographicMapCellPosition)
        if (([JR]::eq($layerInterface, [AllBinaryLayer]::NULL_ALLBINARY_LAYER))) {
            $layerInterface = [WaypointCellPositionHistory]::getInstance_0().getLayerInterface_1($geographicMapCellPosition)
        }
        return $layerInterface
        return $null
    }
}


