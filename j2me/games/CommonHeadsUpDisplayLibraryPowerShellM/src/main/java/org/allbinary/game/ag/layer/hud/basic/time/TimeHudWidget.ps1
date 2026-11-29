# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.time

class TimeHudWidget : BasicHud {
    [object] $TIME_STRING = $null
    [object] $TIME_CHAR_ARRAY = $null
    [object] $offset = 0
    [object] $string = $null
    [object] $totalDigits = 0
    [object] $timer = $null

    [void] initFields_TimeHudWidget() {
        $this.TIME_STRING = 'Time '
        $this.TIME_CHAR_ARRAY = [int[]]@(84, 105, 109, 101, 32)
        $this.string = [PrimitiveLongSingleton]::getInstance_0().ZERO
        $this.totalDigits = 1
    }
    static [object] getInstance_4($location_l, $direction_l, $basicColor_l, $timer_l) {
        return [TimeHudWidget]::new().jinit_TimeHudWidget_5($location_l, $direction_l, 2, $basicColor_l, $timer_l)
        return $null
    }
    [object] jinit_TimeHudWidget_5($location_l, $direction_l, $bufferZone_l, $basicColor_l, $timer_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l)
        $this.initFields_TimeHudWidget()
        $this.timer = $timer_l
        $this.set_0()
        $this.updateMaxHeight = 14
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.updateMaxWidth = [JR]::imul($font.getSize_0(), 5)
        $this.offset = [JR]::i32($font.stringWidth_1($this.TIME_STRING) + [MyFontProcessor]::defaultStringWidth_2($font, 3))
        ([BasicHud]$this).updateMeasurement_1($graphics)
    }
    [void] update_0() {
        $this.timer.update_0()
        $this.set_0()
    }
    [void] set_0() {
        $this.string = $this.timer.getTimeChars_0()
        $this.totalDigits = $this.timer.getCurrentTotalDigits_0()
    }
    [object] getTimer_0() {
        return $this.timer
        return $null
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintDX_8($graphics, $this.TIME_CHAR_ARRAY, 0, $this.TIME_CHAR_ARRAY.Length, $this.string, 0, $this.totalDigits, $this.offset)
    }
}


