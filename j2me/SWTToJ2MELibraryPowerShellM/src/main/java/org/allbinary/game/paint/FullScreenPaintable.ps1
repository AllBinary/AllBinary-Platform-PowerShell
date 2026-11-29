# Generated Code Do Not Modify
# package org.allbinary.game.paint

class FullScreenPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfo = $null
    [object] $myFontProcessor = $null
    [object] $FULLSCREEN_TEXT = $null
    [object] $anchor = 0
    [object] $Y = 0
    [object] $beginWidth = 0

    [void] initFields_FullScreenPaintable() {
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.FULLSCREEN_TEXT = 'F11 - Toggle Fullscreen'
        $this.anchor = [Anchor]::TOP_LEFT
    }
    static [object] getInstance_0() {
        return [FullScreenPaintable]::new().jinit_FullScreenPaintable_0()
        return $null
    }
    [object] jinit_FullScreenPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_FullScreenPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.Y = [JR]::imul(4, $font.getHeight_0())
        $this.beginWidth = (([int]$font.stringWidth_1($this.FULLSCREEN_TEXT) -shr 1))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $halfWidth = $this.displayInfo.getLastHalfWidth_0()
        $height = $this.displayInfo.getLastHeight_0()
        $graphics.drawString_4($this.FULLSCREEN_TEXT, [JR]::i32($halfWidth - $this.beginWidth), [JR]::i32($height - $this.Y), $this.anchor)
    }
}


