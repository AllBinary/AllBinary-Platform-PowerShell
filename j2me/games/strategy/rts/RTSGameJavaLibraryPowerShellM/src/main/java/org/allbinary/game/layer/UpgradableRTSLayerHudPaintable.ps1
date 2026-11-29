# Generated Code Do Not Modify
# package org.allbinary.game.layer

class UpgradableRTSLayerHudPaintable : SelectionHudPaintable {
    [object] $PERCENT = $null
    [object] $rtsLayer = $null
    [object] $costY = 0
    [object] $costY1 = 0
    [object] $percentCompleteX2 = 0
    [object] $rtsLayerCompositePaintableLateInit = $null
    [object] $charHeight = 0
    [object] $charWidth = 0
    [object] $percentComplete = 0
    [object] $percentCompleteX = 0
    [object] $percentCompleteArray = $null
    [object] $currentTotalDigits = 0
    static [object] $instance = $null

    static UpgradableRTSLayerHudPaintable() {
        [UpgradableRTSLayerHudPaintable]::instance = [UpgradableRTSLayerHudPaintable]::new().jinit_UpgradableRTSLayerHudPaintable_0()
    }

    [void] initFields_UpgradableRTSLayerHudPaintable() {
        $this.PERCENT = '%'
        $this.rtsLayer = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        $this.percentCompleteArray = [CharArrayFactory]::getInstance_0().getZeroCharArray_0()
    }
    static [object] getInstance_0() {
        return [UpgradableRTSLayerHudPaintable]::instance
        return $null
    }
    [object] jinit_UpgradableRTSLayerHudPaintable_0() {
        $this.jinit_SelectionHudPaintable_0()
        $this.initFields_UpgradableRTSLayerHudPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        ([SelectionHudPaintable]$this).updateMeasurement_1($graphics)
        $font = $graphics.getFont_0()
        $this.charHeight = $font.getHeight_0()
        $this.charWidth = [MyFontProcessor]::defaultCharWidth_1($font)
    }
    [void] update_0() {
        ([SelectionHudPaintable]$this).update_0()
        $commonButtons = [CommonButtons]::getInstance_0()
        $this.costY = (($this.y + $commonButtons.STANDARD_BUTTON_SIZE))
        $this.costY1 = ((($this.y + $commonButtons.STANDARD_BUTTON_SIZE) - $this.charHeight))
        $this.percentCompleteX2 = (($this.imageX + $commonButtons.STANDARD_BUTTON_SIZE) - $this.charWidth)
        $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        if (($displayInfoSingleton.getLastWidth_0() -gt 320)) {
            $this.rtsLayerCompositePaintableLateInit = [UpgradableWideRTSLayerPaintable]::new().jinit_UpgradableWideRTSLayerPaintable_1($this)
        } else {
            $this.rtsLayerCompositePaintableLateInit = [RTSLayerCompositePaintable]::new().jinit_RTSLayerCompositePaintable_1($this)
        }
    }
    [void] updateSelectionInfo_0() {
        $rtsLayer_l = $this.getRtsLayer_0()
        $this.rtsLayerCompositePaintableLateInit.update_1($rtsLayer_l)
        $this.setAnimationInterface_1($rtsLayer_l.getVerticleBuildAnimationInterface_0())
        $this.setName_1($rtsLayer_l.getName_0())
    }
    [void] updateInfo_0() {
        $rtsLayer_l = $this.getRtsLayer_0()
        $this.percentComplete = $rtsLayer_l.getPercentComplete_0()
        if (($this.percentComplete -lt 10)) {
            $this.percentCompleteX = 32
        } elseif (($this.percentComplete -lt 100)) {
            $this.percentCompleteX = 24
        } else {
            $this.percentCompleteX = 16
        }
        $this.percentCompleteArray = $this.getPrimitiveLongUtil_0().getCharArray_1($this.percentComplete)
        $this.currentTotalDigits = $this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0()
    }
    [void] paint_1($graphics) {
        ([SelectionHudPaintable]$this).paint_1($graphics)
        $this.rtsLayerCompositePaintableLateInit.paint_1($graphics)
        $graphics.drawChars_6($this.percentCompleteArray, 0, $this.currentTotalDigits, ($this.imageX + $this.percentCompleteX), $this.costY, 0)
        $graphics.drawString_4($this.PERCENT, $this.percentCompleteX2, $this.costY, 0)
        $this.getAnimationInterface_0().paintXY_3($graphics, $this.imageX, $this.y)
    }
    [void] setRtsLayer_1($rtsLayer_l) {
        $this.rtsLayer = $rtsLayer_l
    }
    [object] getRtsLayer_0() {
        return $this.rtsLayer
        return $null
    }
}


