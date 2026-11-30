# Generated Code Do Not Modify
# package org.allbinary.game.paint

class AboutPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $ABOUT = $null
    [object] $info = $null
    [object] $developers = $null
    [object] $paintableArray = $null
    [object] $myFontProcessor = $null
    [object] $charHeight = 0
    [object] $aboutBeginWidth = 0
    [object] $infoBeginWidth = $null
    [object] $developersBeginWidth = $null
    [object] $anchor = 0

    [void] initFields_AboutPaintable() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.ABOUT = [CanvasStrings]::getInstance_0().ABOUT
        $this.paintableArray = [object[]]@(,($this))
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.anchor = [Anchor]::TOP_LEFT
    }
    static [object] getInstance_2($info_l, $developers_l) {
        return [AboutPaintable]::new().jinit_AboutPaintable_2($info_l, $developers_l)
        return $null
    }
    [object] jinit_AboutPaintable_2($info_l, $developers_l) {
        $this.jinit_Paintable_0()
        $this.initFields_AboutPaintable()
        $this.info = $info_l
        $this.infoBeginWidth = [int[]]::new($this.info.Length)
        $this.developers = $developers_l
        $this.developersBeginWidth = [int[]]::new($this.developers.Length)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.charHeight = $font.getHeight_0()
        $this.aboutBeginWidth = (([int]$font.stringWidth_1($this.ABOUT) -shr 1))
        $infoSize = $this.info.Length
        $index = 0
        for (; ($index -lt $infoSize); $index++) {
            $this.infoBeginWidth[$index] = (([int]$font.stringWidth_1($this.info[$index]) -shr 1))
        }
        $size = $this.developers.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.developersBeginWidth[$index] = (([int]$font.stringWidth_1($this.developers[$index]) -shr 1))
        }
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [object] getPaintableArrayInstance_0() {
        return $this.paintableArray
        return $null
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $halfWidth = $this.displayInfoSingleton.getLastHalfWidth_0()
        $graphics.drawString_4($this.ABOUT, [JR]::i32($halfWidth - $this.aboutBeginWidth), [JR]::imul(2, $this.charHeight), $this.anchor)
        $infoSize = $this.info.Length
        $index = 0
        for (; ($index -lt $infoSize); $index++) {
            $graphics.drawString_4($this.info[$index], [JR]::i32($halfWidth - $this.infoBeginWidth[$index]), [JR]::imul(([JR]::i32(4 + $index)), $this.charHeight), $this.anchor)
        }
        $size = $this.developers.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphics.drawString_4($this.developers[$index], [JR]::i32($halfWidth - $this.developersBeginWidth[$index]), [JR]::imul(([JR]::i32([JR]::i32(5 + $infoSize) + $index)), $this.charHeight), $this.anchor)
        }
    }
}


