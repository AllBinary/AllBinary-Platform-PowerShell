# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.score

class ScoreHudWidget : NumberStringHud {

    [void] initFields_ScoreHudWidget() {
    }
    static [object] getInstance_3($maxscore, $location_l, $direction_l) {
        return [ScoreHudWidget]::new().jinit_ScoreHudWidget_5($maxscore, $location_l, $direction_l, 2, [BasicColorFactory]::getInstance_0().GREY)
        return $null
    }
    [object] jinit_ScoreHudWidget_5($maxscore, $location_l, $direction_l, $bufferZone_l, $basicColor_l) {
        $this.jinit_NumberStringHud_6('Pts ', $maxscore, $location_l, $direction_l, $bufferZone_l, $basicColor_l)
        $this.initFields_ScoreHudWidget()
        $this.updateMaxHeight = 14
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.updateMaxWidth = [JR]::imul($font.getSize_0(), 5)
        ([NumberStringHud]$this).updateMeasurement_1($graphics)
    }
}


