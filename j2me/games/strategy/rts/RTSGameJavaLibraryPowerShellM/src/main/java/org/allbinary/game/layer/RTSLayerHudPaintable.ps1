# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerHudPaintable : SelectionHudPaintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $weaponProperties = $null
    [object] $rtsLayer = $null
    [object] $costY = 0
    [object] $costY1 = 0
    [object] $fontHeight = 0
    static [object] $instance = $null

    static RTSLayerHudPaintable() {
        [RTSLayerHudPaintable]::instance = [RTSLayerHudPaintable]::new().jinit_RTSLayerHudPaintable_0()
    }

    [void] initFields_RTSLayerHudPaintable() {
        $this.weaponProperties = [StringUtil]::getInstance_0().getArrayInstance_0()
        $this.rtsLayer = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
    }
    static [object] getInstance_0() {
        return [RTSLayerHudPaintable]::instance
        return $null
    }
    [object] jinit_RTSLayerHudPaintable_0() {
        $this.jinit_SelectionHudPaintable_0()
        $this.initFields_RTSLayerHudPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        ([SelectionHudPaintable]$this).updateMeasurement_1($graphics)
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.costY1 = (($this.y + ([JR]::imul(([JR]::i32($this.weaponProperties.Length + 1)), $this.fontHeight))))
        if ((-not [AndroidUtil]::isAndroid_0())) {
            $this.costY = $this.costY1
        } else {
            $this.costY = (($this.y + ([JR]::imul(([JR]::i32($this.weaponProperties.Length + 2)), $this.fontHeight))))
        }
    }
    [void] updateSelectionInfo_0() {
        $this.setName_1($this.getRtsLayer_0().getName_0())
        $partInterface = $this.getRtsLayer_0().getPartInterfaceArray_0()[0]
        $this.weaponProperties = $partInterface.getWeaponProperties_0().toStringArray_0()
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] paint_1($graphics) {
        ([SelectionHudPaintable]$this).paint_1($graphics)
        $size = $this.weaponProperties.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphics.drawString_4($this.weaponProperties[$index], $this.textX, ($this.y + ([JR]::imul(([JR]::i32($index + 1)), $this.fontHeight))), 0)
        }
    }
    [void] setRtsLayer_1($rtsLayer_l) {
        $this.rtsLayer = $rtsLayer_l
    }
    [object] getRtsLayer_0() {
        return $this.rtsLayer
        return $null
    }
}


