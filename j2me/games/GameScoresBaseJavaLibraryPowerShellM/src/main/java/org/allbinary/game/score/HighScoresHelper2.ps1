# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresHelper2 : HighScoresHelperBase {
    [object] $circularIndexUtil = $null
    [object] $selectedHighScores = $null

    [void] initFields_HighScoresHelper2() {
        $this.circularIndexUtil = [CircularIndexUtil]::createInstanceAt_2(0, 0)
        $this.selectedHighScores = [NullHighScoresSingletonFactory]::getInstance_0()
    }

    [object] jinit_HighScoresHelper2_0() {
        $this.jinit_HighScoresHelperBase_0()
        $this.initFields_HighScoresHelper2()
        return $this
    }
    [void] setSelectedHighScores_1($selectedHighScores_l) {
        $this.selectedHighScores = $selectedHighScores_l
    }
    [object] getSelectedHighScores_0() {
        return $this.selectedHighScores
        return $null
    }
    [void] setHighScoresArray_1($highScoresArrayP_l) {
        ([HighScoresHelperBase]$this).setHighScoresArray_1($highScoresArrayP_l)
        $this.circularIndexUtil.setSize_1($this.highScoresArrayP.Length)
        $this.selectHighScores_0()
    }
    [void] selectHighScores_0() {
        if (($this.highScoresArrayP.Length -eq 0)) {
            $this.setSelectedHighScores_1([NullHighScoresSingletonFactory]::getInstance_0())
            return
        }
        $this.circularIndexUtil.next_0()
        $highScores = $this.highScoresArrayP[$this.circularIndexUtil.getIndex_0()]
        $index = 0
        while ((($highScores.getTotal_0() -lt 1) -and ($index -lt $this.highScoresArrayP.Length))) {
            $highScores = $this.highScoresArrayP[$this.circularIndexUtil.next_0()]
            $index++
        }
        $this.setSelectedHighScores_1($highScores)
    }
}


