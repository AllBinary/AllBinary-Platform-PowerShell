# Generated Code Do Not Modify
# package org.allbinary.game.layer

class UpgradableWideRTSLayerPaintable : RTSLayerCompositePaintable {
    [object] $cost = $null

    [void] initFields_UpgradableWideRTSLayerPaintable() {
        $this.cost = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_UpgradableWideRTSLayerPaintable_1($upgradableRTSLayerHudPaintable_l) {
        $this.jinit_RTSLayerCompositePaintable_1($upgradableRTSLayerHudPaintable_l)
        $this.initFields_UpgradableWideRTSLayerPaintable()
        return $this
    }
    [void] update_1($rtsLayer) {
        ([RTSLayerCompositePaintable]$this).update_1($rtsLayer)
        $this.setCost_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.getUpgradeCost_0()).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.getDownGradeCost_0()).toString_0())
    }
    [void] paint_1($graphics) {
        $graphics.drawString_4($this.getCost_0(), $this.upgradableRTSLayerHudPaintable.textX, $this.upgradableRTSLayerHudPaintable.costY, 0)
    }
    [void] setCost_1($cost_l) {
        $this.cost = $cost_l
    }
    [object] getCost_0() {
        return $this.cost
        return $null
    }
}


