# Generated Code Do Not Modify
# package org.allbinary.game.layer

class TileLayerItem : ABCustomItem {
    static [string] $jinterfaces = ' ABCustomItemInterface '
    [object] $tiledLayer = $null

    [void] initFields_TileLayerItem() {
    }
    [object] jinit_TileLayerItem_6($label, $tiledLayer_l, $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_TileLayerItem()
        $this.tiledLayer = $tiledLayer_l
        return $this
    }
    [void] setOwner_1($owner_l) {
    }
    [object] getMinimumWidth_0() {
        return $this.tiledLayer.getWidth_0()
        return $null
    }
    [object] getMinimumHeight_0() {
        return $this.tiledLayer.getHeight_0()
        return $null
    }
    [object] getMinContentHeight_0() {
        return $this.tiledLayer.getHeight_0()
        return $null
    }
    [object] getMinContentWidth_0() {
        return $this.tiledLayer.getWidth_0()
        return $null
    }
    [object] getPrefContentHeight_1($width_l) {
        return $this.tiledLayer.getHeight_0()
        return $null
    }
    [object] getPrefContentWidth_1($height_l) {
        return $this.tiledLayer.getWidth_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.tiledLayer.setPosition_3($x, $y, $this.tiledLayer.getZP_0())
        $this.tiledLayer.paint_1($graphics)
    }
    [void] paintUnselected_3($graphics, $x, $y) {
    }
    [object] getLabel_0() {
        return ([ABCustomItem]$this).getLabel_0()
        return $null
    }
}


