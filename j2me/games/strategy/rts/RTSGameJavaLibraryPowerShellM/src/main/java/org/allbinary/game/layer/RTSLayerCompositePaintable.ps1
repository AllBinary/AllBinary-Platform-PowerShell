# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerCompositePaintable : Paintable {
    [object] $upgradeCost = $null
    [object] $downGradeCost = $null
    [object] $UPGRADE = $null
    [object] $DOWNGRADE = $null
    [object] $upgradableRTSLayerHudPaintable = $null

    [void] initFields_RTSLayerCompositePaintable() {
        $this.upgradeCost = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.downGradeCost = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.UPGRADE = 'Up: $'
        $this.DOWNGRADE = 'Down: $-'
    }
    [object] jinit_RTSLayerCompositePaintable_1($upgradableRTSLayerHudPaintable_l) {
        $this.jinit_Paintable_0()
        $this.initFields_RTSLayerCompositePaintable()
        $this.upgradableRTSLayerHudPaintable = $upgradableRTSLayerHudPaintable_l
        return $this
    }
    [void] update_1($rtsLayer) {
        if ($rtsLayer.isUpgradeable_0()) {
            $this.setUpgradeCost_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.UPGRADE).appendint_1([JR]::d2i($rtsLayer.getUpgradeCost_0())).toString_0())
        } else {
            $this.setUpgradeCost_1([StringUtil]::getInstance_0().EMPTY_STRING)
        }
        if ($rtsLayer.isDowngradeable_0()) {
            $this.setDownGradeCost_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.DOWNGRADE).appendint_1($rtsLayer.getDowngradeCost_0()).toString_0())
        } else {
            $this.setDownGradeCost_1([StringUtil]::getInstance_0().EMPTY_STRING)
        }
    }
    [void] paint_1($graphics) {
        $graphics.drawString_4($this.getDownGradeCost_0(), $this.upgradableRTSLayerHudPaintable.textX, $this.upgradableRTSLayerHudPaintable.costY1, 0)
        $graphics.drawString_4($this.getUpgradeCost_0(), $this.upgradableRTSLayerHudPaintable.textX, $this.upgradableRTSLayerHudPaintable.costY, 0)
    }
    [void] setUpgradeCost_1($upgradeCost_l) {
        $this.upgradeCost = $upgradeCost_l
    }
    [object] getUpgradeCost_0() {
        return $this.upgradeCost
        return $null
    }
    [void] setDownGradeCost_1($downGradeCost_l) {
        $this.downGradeCost = $downGradeCost_l
    }
    [object] getDownGradeCost_0() {
        return $this.downGradeCost
        return $null
    }
}


