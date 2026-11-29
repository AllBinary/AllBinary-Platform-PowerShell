# Generated Code Do Not Modify
# package org.allbinary.game.paint

class OwnershipPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $logUtil = $null
    [object] $displayInfo = $null
    [object] $myFontProcessor = $null
    [object] $COPYRIGHT = $null
    [object] $basicColor = $null
    [object] $color = 0
    [object] $anchor = 0
    [object] $COPYRIGHT_Y = 0
    [object] $beginWidth = 0

    [void] initFields_OwnershipPaintable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.COPYRIGHT = 'AllBinary Copyright (c) 2011'
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
        $this.color = $this.basicColor.intValue_0()
        $this.anchor = [Anchor]::TOP_LEFT
    }
    static [object] getInstance_0() {
        return [OwnershipPaintable]::new().jinit_OwnershipPaintable_0()
        return $null
    }
    [object] jinit_OwnershipPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_OwnershipPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.COPYRIGHT_Y = [JR]::imul(2, $font.getHeight_0())
        $this.beginWidth = (([int]$font.stringWidth_1($this.COPYRIGHT) -shr 1))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
        $this.color = $basicColor_l.intValue_0()
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.setColor_1($this.color)
        $halfWidth = $this.displayInfo.getLastHalfWidth_0()
        $height = $this.displayInfo.getLastHeight_0()
        $graphics.drawString_4($this.COPYRIGHT, [JR]::i32($halfWidth - $this.beginWidth), [JR]::i32($height - $this.COPYRIGHT_Y), $this.anchor)
    }
}


