# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.level

class LevelHudWidget : BasicHud {
    static [string] $jinterfaces = ' PaintableInterface '
    [object] $level = 0
    [object] $maxlevel = 0
    [object] $levelString = $null
    [object] $levelNumberCharArray = $null
    [object] $levelNumberTotalDigits = 0
    [object] $offset = 0
    [object] $primitiveLongUtil = $null

    [void] initFields_LevelHudWidget() {
        $this.levelNumberCharArray = [NullUtil]::getInstance_0().NULL_CHAR_ARRAY
    }
    static [object] createHud_3($maxlevel_l, $location_l, $direction_l) {
        return [LevelHudWidget]::new().jinit_LevelHudWidget_3($maxlevel_l, $location_l, $direction_l)
        return $null
    }
    [object] jinit_LevelHudWidget_3($maxlevel_l, $location_l, $direction_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, [BasicColorFactory]::getInstance_0().GREY)
        $this.initFields_LevelHudWidget()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(1000)
        $LEVEL_l = 'Lv '
        $this.levelString = $LEVEL_l.toCharArray_0()
        $this.maxlevel = $maxlevel_l
        $this.level = $maxlevel_l
        $this.update_0()
        $this.updateMaxHeight = 14
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.updateMaxWidth = [JR]::imul($font.getSize_0(), 4)
        $this.offset = [JR]::i32($font.charsWidth_3($this.levelString, 0, $this.levelString.Length) + $font.getSize_0())
        ([BasicHud]$this).updateMeasurement_1($graphics)
    }
    [void] update_0() {
        $this.levelNumberCharArray = $this.primitiveLongUtil.getCharArray_1($this.level)
        $this.levelNumberTotalDigits = $this.primitiveLongUtil.getCurrentTotalDigits_0()
    }
    [void] setLevel_1($level_l) {
        $this.level = $level_l
        $this.update_0()
    }
    [void] nextLevel_0() {
        $this.level++
        $this.update_0()
    }
    [void] previousLevel_0() {
        $this.level--
        if (($this.level -lt 0)) {
            $this.level = 0
        }
        $this.update_0()
    }
    [object] isComplete_0() {
        if (($this.level -le $this.maxlevel)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintDX_8($graphics, $this.levelString, 0, $this.levelString.Length, $this.levelNumberCharArray, 0, $this.levelNumberTotalDigits, $this.offset)
    }
    [void] paintThreed_1($graphics) {
    }
}


