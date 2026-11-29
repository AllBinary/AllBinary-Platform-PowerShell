# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresHelper : HighScoresHelperBase {
    [object] $circularIndexUtil = $null
    [object] $lastIndex = 0

    [void] initFields_HighScoresHelper() {
        $this.circularIndexUtil = [CircularIndexUtil]::createInstanceAt_2(0, 0)
        $this.lastIndex = [JR]::i32(-1)
    }

    [object] jinit_HighScoresHelper_0() {
        $this.jinit_HighScoresHelperBase_0()
        $this.initFields_HighScoresHelper()
        return $this
    }
    [void] setHighScoresArray_1($highScoresArrayP_l) {
        ([HighScoresHelperBase]$this).setHighScoresArray_1($highScoresArrayP_l)
        $this.circularIndexUtil.setSize_1($this.highScoresArrayP.Length)
    }
    [object] getNextHighScores_0() {
        $highScores = $this.highScoresArrayP[$this.circularIndexUtil.getIndex_0()]
        $index = 0
        while ((((($highScores.getTotal_0() -lt 1) -or ($this.lastIndex -eq $this.circularIndexUtil.getIndex_0()))) -and ($index -lt $this.highScoresArrayP.Length))) {
            $this.circularIndexUtil.next_0()
            $highScores = $this.highScoresArrayP[$this.circularIndexUtil.getIndex_0()]
            $index++
        }
        $this.lastIndex = $this.circularIndexUtil.getIndex_0()
        return $highScores
        return $null
    }
    [object] isAnyHighScores_0() {
        if (($this.highScoresArrayP.Length -lt 1)) {
            return $false
        }
        $anyScores = $false
        $highScores = $null
        $index = [JR]::i32($this.highScoresArrayP.Length - 1)
        for (; ($index -ge 0); $index--) {
            $highScores = $this.highScoresArrayP[$index]
            if (($highScores.getTotal_0() -gt 0)) {
                $anyScores = $true
            }
        }
        return $anyScores
        return $null
    }
}


