# Generated Code Do Not Modify
# package org.allbinary.game.view

class TileLayerPositionIntoViewPosition : ViewPosition {
    [object] $tiledLayer = $null

    [void] initFields_TileLayerPositionIntoViewPosition() {
        $this.tiledLayer = [NullLayer]::getInstance_0()
    }
    [object] jinit_TileLayerPositionIntoViewPosition_0() {
        $this.jinit_ViewPosition_3(0, 0, 0)
        $this.initFields_TileLayerPositionIntoViewPosition()
        return $this
    }
    [object] getX_0() {
        return (([ViewPosition]$this).getX_0() - $this.tiledLayer.getXP_0())
        return $null
    }
    [object] getY_0() {
        return (([ViewPosition]$this).getY_0() - $this.tiledLayer.getYP_0())
        return $null
    }
    [object] getZ_0() {
        return (([ViewPosition]$this).getZ_0() - $this.tiledLayer.getZP_0())
        return $null
    }
    [void] setTiledLayer_1($tiledLayer_l) {
        $this.tiledLayer = $tiledLayer_l
    }
}


