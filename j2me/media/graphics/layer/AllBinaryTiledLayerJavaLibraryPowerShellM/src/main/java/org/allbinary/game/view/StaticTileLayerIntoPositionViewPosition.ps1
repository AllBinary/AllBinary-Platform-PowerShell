# Generated Code Do Not Modify
# package org.allbinary.game.view

class StaticTileLayerIntoPositionViewPosition : ViewPosition {
    static [object] $tiledLayer = $null
    static [object] $layer = $null

    static StaticTileLayerIntoPositionViewPosition() {
        [StaticTileLayerIntoPositionViewPosition]::tiledLayer = [NullLayer]::getInstance_0()
        [StaticTileLayerIntoPositionViewPosition]::layer = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }

    [void] initFields_StaticTileLayerIntoPositionViewPosition() {
    }
    [object] jinit_StaticTileLayerIntoPositionViewPosition_0() {
        $this.jinit_ViewPosition_3(0, 0, 0)
        $this.initFields_StaticTileLayerIntoPositionViewPosition()
        return $this
    }
    [object] getX_0() {
        return (([ViewPosition]$this).getX_0() - [StaticTileLayerIntoPositionViewPosition]::tiledLayer.getXP_0())
        return $null
    }
    [object] getY_0() {
        return (([ViewPosition]$this).getY_0() - [StaticTileLayerIntoPositionViewPosition]::tiledLayer.getYP_0())
        return $null
    }
    [object] getZ_0() {
        return (([ViewPosition]$this).getZ_0() - [StaticTileLayerIntoPositionViewPosition]::tiledLayer.getZP_0())
        return $null
    }
    static [void] setTiledLayer_1($tiledLayer_l) {
        [StaticTileLayerIntoPositionViewPosition]::tiledLayer = $tiledLayer_l
    }
}


