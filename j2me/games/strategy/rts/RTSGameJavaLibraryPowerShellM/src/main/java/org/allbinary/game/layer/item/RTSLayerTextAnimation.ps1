# Generated Code Do Not Modify
# package org.allbinary.game.layer.item

class RTSLayerTextAnimation : Animation {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $image = $null
    [object] $text = $null
    [object] $myFontProcessor = $null
    [object] $fontHeight = 0

    [void] initFields_RTSLayerTextAnimation() {
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.fontHeight = 0
    }
    [object] jinit_RTSLayerTextAnimation_2($text_l, $image_l) {
        $this.jinit_Animation_0()
        $this.initFields_RTSLayerTextAnimation()
        $this.text = $text_l
        $this.image = $image_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        ([Animation]$this).paintXY_3($graphics, $x, $y)
        $adjustedCostY = [JR]::i32($this.image.getHeight_0() - $this.fontHeight)
        $graphics.drawString_4($this.text, $x, [JR]::i32($y + $adjustedCostY), 0)
    }
}


