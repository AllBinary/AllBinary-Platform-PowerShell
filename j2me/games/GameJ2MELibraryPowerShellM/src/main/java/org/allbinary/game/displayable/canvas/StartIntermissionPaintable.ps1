# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class StartIntermissionPaintable : InitUpdatePaintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $fontDebugFactory = $null
    [object] $basicSetColorUtil = $null
    [object] $gameCanvas = $null
    [object] $stringArray = $null
    [object] $fontSize = 0
    [object] $font = $null
    [object] $lastWidth = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $basicColor = $null
    [object] $color = 0
    [object] $lineYOffsetArray = $null
    [object] $hasChanged = $false
    [object] $anchor = 0
    [object] $fontHeightP = 0
    [object] $BEGIN_LEVEL = $null
    [object] $EMPTY_STRING = $null

    [void] initFields_StartIntermissionPaintable() {
        $this.fontDebugFactory = [FontDebugFactory]::getInstance_0()
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.basicColor = [BasicColorFactory]::getInstance_0().BLACK
        $this.lineYOffsetArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
        $this.hasChanged = $true
        $this.anchor = [Anchor]::TOP_LEFT
        $this.BEGIN_LEVEL = 'Begin Level '
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_StartIntermissionPaintable_4($gameCanvas_l, $stringArray_l, $basicColor_l, $font_l) {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_StartIntermissionPaintable()
        $this.gameCanvas = $gameCanvas_l
        $this.stringArray = $stringArray_l
        $this.lastWidth = [int[]]::new($this.stringArray.Length)
        $this.setBasicColorP_1($basicColor_l)
        $this.color = $basicColor_l.intValue_0()
        $this.fontSize = $font_l.getSize_0()
        $this.font = $font_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font_l = $graphics.getFont_0()
        $this.fontHeightP = $font_l.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $existingFont = $graphics.getFont_0()
        $this.fontDebugFactory.setFont_2($this.font, $graphics)
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.basicColor, $this.color)
        $beginWidth = 0
        $index = [JR]::i32($this.lineYOffsetArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            if ($this.hasChanged) {
                $this.lastWidth[$index] = (([int]$graphics.getFont_0().stringWidth_1($this.stringArray[$index]) -shr 1))
            }
            $beginWidth = $this.lastWidth[$index]
            $graphics.drawString_4($this.stringArray[$index], [JR]::i32($displayInfo.getLastHalfWidth_0() - $beginWidth), [JR]::i32($displayInfo.getLastHalfHeight_0() - $this.lineYOffsetArray[$index]), $this.anchor)
        }
        $this.hasChanged = $false
        $this.fontDebugFactory.setFont_2($existingFont, $graphics)
    }
    [void] update_0() {
        $level = $this.gameCanvas.getLayerManager_0().getGameInfo_0().getCurrentLevel_0()
        $this.stringArray[0] = [StringMaker]::new().jinit_StringMaker_0().append_1($this.BEGIN_LEVEL).appendint_1($level).toString_0()
        $index = [JR]::i32($this.stringArray.Length - 1)
        for (; ($index -ge 1); $index--) {
            $this.stringArray[$index] = $this.EMPTY_STRING
        }
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
}


