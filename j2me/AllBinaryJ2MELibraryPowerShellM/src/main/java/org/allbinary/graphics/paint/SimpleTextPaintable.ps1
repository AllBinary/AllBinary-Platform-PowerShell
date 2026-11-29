# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class SimpleTextPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $text = $null
    [object] $basicColor = $null
    [object] $topScoresWidth = 0
    [object] $fontHeight = 0
    [object] $anchor = 0

    [void] initFields_SimpleTextPaintable() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.topScoresWidth = 0
        $this.fontHeight = 0
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_SimpleTextPaintable_2($text_l, $basicColor_l) {
        $this.jinit_Paintable_0()
        $this.initFields_SimpleTextPaintable()
        $this.text = $text_l
        $this.basicColor = $basicColor_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.topScoresWidth = (([int]$font.stringWidth_1($this.text) -shr 1))
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $width = $this.displayInfoSingleton.getLast_0()[$this.displayInfoSingleton.WIDTH]
        $graphics.setColor_1($this.getBasicColorP_0().intValue_0())
        $graphics.drawString_4($this.text, [JR]::i32((([int]$width -shr 1)) - $this.topScoresWidth), $this.fontHeight, $this.anchor)
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setText_1($text_l) {
        $this.text = $text_l
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [object] getText_0() {
        return $this.text
        return $null
    }
}


