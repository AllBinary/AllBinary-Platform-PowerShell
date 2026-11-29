# Generated Code Do Not Modify
# package org.allbinary.game.paint.help

class HelpPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfo = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $anchor = 0
    [object] $title = $null
    [object] $inputInfo = $null
    [object] $basicColor = $null
    [object] $titleBeginWidth = 0
    [object] $beginWidthArray = $null
    [object] $charHeight = 0

    [void] initFields_HelpPaintable() {
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.anchor = [Anchor]::TOP_LEFT
        $this.inputInfo = [StringUtil]::getInstance_0().getArrayInstance_0()
        $this.beginWidthArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
    }
    [object] jinit_HelpPaintable_3($title_l, $backgroundBasicColor, $basicColor_l) {
        $this.jinit_Paintable_0()
        $this.initFields_HelpPaintable()
        $this.title = $title_l
        $this.basicColor = $basicColor_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.titleBeginWidth = (([int]$font.stringWidth_1($this.title) -shr 1))
        $this.charHeight = $font.getHeight_0()
        $size = $this.inputInfo.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.beginWidthArray[$index] = (([int]$font.stringWidth_1($this.inputInfo[$index]) -shr 1))
        }
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] setInputInfoP_1($inputInfo_l) {
        $this.inputInfo = $inputInfo_l
        $this.beginWidthArray = [int[]]::new($this.inputInfo.Length)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $halfWidth = $this.displayInfo.getLastHalfWidth_0()
        $graphics.setColor_1($this.basicColor.intValue_0())
        $graphics.drawString_4($this.title, [JR]::i32($halfWidth - $this.titleBeginWidth), $this.charHeight, $this.anchor)
        $size = $this.inputInfo.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphics.drawString_4($this.inputInfo[$index], [JR]::i32($halfWidth - $this.beginWidthArray[$index]), [JR]::imul(([JR]::i32($index + 3)), $this.charHeight), $this.anchor)
        }
    }
}


