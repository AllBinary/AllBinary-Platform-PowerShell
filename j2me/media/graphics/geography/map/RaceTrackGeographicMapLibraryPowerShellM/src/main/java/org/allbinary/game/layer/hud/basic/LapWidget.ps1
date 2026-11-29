# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic

class LapWidget : BasicHud {
    [object] $LAP_STR = $null
    [object] $OF_STR = $null
    [object] $string = $null

    [void] initFields_LapWidget() {
        $this.LAP_STR = 'Lap '
        $this.OF_STR = ' of '
        $this.string = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_LapWidget_3($location_l, $direction_l, $basicColor_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, $basicColor_l)
        $this.initFields_LapWidget()
        $this.updateMaxHeight = 15
        $this.updateMaxWidth = 40
        return $this
    }
    [void] update_1($lapInfo) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.LAP_STR)
        $stringBuffer.appendint_1($lapInfo.getCurrentLap_0())
        $stringBuffer.append_1($this.OF_STR)
        $stringBuffer.appendint_1($lapInfo.getTotalLaps_0())
        $this.string = $stringBuffer.toString_0()
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintString_2($graphics, $this.string)
    }
}


