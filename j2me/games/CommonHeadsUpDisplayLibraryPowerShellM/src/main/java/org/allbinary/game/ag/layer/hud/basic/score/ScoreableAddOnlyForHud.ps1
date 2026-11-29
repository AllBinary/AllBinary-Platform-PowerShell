# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.score

class ScoreableAddOnlyForHud : Scoreable {
    [object] $scoreHudWidget = $null

    [void] initFields_ScoreableAddOnlyForHud() {
    }
    [object] jinit_ScoreableAddOnlyForHud_1($scoreVectorGraphic) {
        $this.jinit_Scoreable_1(0)
        $this.initFields_ScoreableAddOnlyForHud()
        $this.scoreHudWidget = $scoreVectorGraphic
        $this.getScoreHudWidget_0().set_1(0)
        return $this
    }
    [void] removePoints_1($points_l) {
    }
    [void] addPoints_1($points_l) {
        ([Scoreable]$this).addPoints_1($points_l)
        $this.getScoreHudWidget_0().add_1($points_l)
    }
    [object] getScoreHudWidget_0() {
        return $this.scoreHudWidget
        return $null
    }
}


