# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic

class PositionWidget : BasicHud {
    [object] $position = 0
    [object] $positionString = $null

    [void] initFields_PositionWidget() {
        $this.positionString = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_PositionWidget_4($position_l, $location_l, $direction_l, $basicColor_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, $basicColor_l)
        $this.initFields_PositionWidget()
        $this.updateMaxHeight = 10
        $this.updateMaxWidth = 40
        return $this
    }
    [object] get_0() {
        return $this.position
        return $null
    }
    [void] set_1($position_l) {
        $this.position = $position_l
        $this.positionString = [PositionWidget]::toString_1($this.get_0())
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintString_2($graphics, $this.positionString)
    }
    static [object] toString_1($position_l) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JInteger]::toString_1($position_l))
        if (($position_l -eq 1)) {
            $stringBuffer.append_1('st')
        } elseif (($position_l -eq 2)) {
            $stringBuffer.append_1('nd')
        } elseif (($position_l -eq 3)) {
            $stringBuffer.append_1('rd')
        } else {
            $stringBuffer.append_1('th')
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


