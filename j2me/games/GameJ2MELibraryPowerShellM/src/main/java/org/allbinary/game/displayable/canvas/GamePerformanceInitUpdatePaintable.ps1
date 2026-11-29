# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GamePerformanceInitUpdatePaintable : InitUpdatePaintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $halfHeight = 0
    [object] $yArray = $null
    [object] $myFontProcessor = $null
    [object] $baseRefreshHelperCharArray = $null
    [object] $defaultStringWidth = 0
    [object] $RED = 0

    [void] initFields_GamePerformanceInitUpdatePaintable() {
        $this.halfHeight = [DisplayInfoSingleton]::getInstance_0().getLastHalfHeight_0()
        $this.yArray = [int[]]@([JR]::i32($this.halfHeight + 30), [JR]::i32($this.halfHeight + 30), [JR]::i32([JR]::i32($this.halfHeight + 30) + 15), [JR]::i32([JR]::i32($this.halfHeight + 30) + 15), [JR]::i32([JR]::i32($this.halfHeight + 30) + 30), [JR]::i32([JR]::i32($this.halfHeight + 30) + 30), [JR]::i32([JR]::i32($this.halfHeight + 30) + 45), [JR]::i32([JR]::i32($this.halfHeight + 30) + 45))
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.baseRefreshHelperCharArray = [JR]::newArray2('int', 0, 0)
        $this.RED = [BasicColorFactory]::getInstance_0().RED.intValue_0()
    }

    [object] jinit_GamePerformanceInitUpdatePaintable_0() {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_GamePerformanceInitUpdatePaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.defaultStringWidth = [MyFontProcessor]::defaultStringWidth_2($font, 2)
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] init_0() {
    }
    [void] update_0() {
        $this.baseRefreshHelperCharArray = [GameStatisticsFactory]::getInstance_0().to2DCharArray_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.setColor_1($this.RED)
        $charArray = $null
        $charArray2 = $null
        $size2 = 0
        $size3 = 0
        $size = [JR]::i32($this.baseRefreshHelperCharArray.Length - 2)
        $index = $size
        for (; ($index -ge 0); $index = [JR]::i32($index - 2)) {
            $charArray = $this.baseRefreshHelperCharArray[$index]
            $charArray2 = $this.baseRefreshHelperCharArray[[JR]::i32($index + 1)]
            $size2 = $charArray.Length
            $size3 = $charArray2.Length
            $graphics.drawChars_6($charArray, 0, $size2, 0, $this.yArray[$index], 0)
            $graphics.drawChars_6($charArray2, 0, $size3, [JR]::imul($size2, $this.defaultStringWidth), $this.yArray[[JR]::i32($index + 1)], 0)
        }
    }
}


