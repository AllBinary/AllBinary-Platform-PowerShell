# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class EndGameProcessor : Processor {
    [object] $gameStateFactory = $null
    [object] $gameCanvas = $null
    [object] $WAIT = 0L

    [void] initFields_EndGameProcessor() {
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.WAIT = 5000L
    }
    [object] jinit_EndGameProcessor_1($gameCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_EndGameProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
        if ($this.gameCanvas.isHighScoreSubmitted_0()) {
            if ($this.gameCanvas.getGameStateTimeHelper_0().isElapsedTNT_1($this.WAIT)) {
                if (([JR]::eq($this.gameCanvas.getGameState_0(), $this.gameStateFactory.SHOW_END_RESULT_GAME_STATE))) {
                    $highScoresBase = $this.gameCanvas.highScoresHelper
                    $highScores = $highScoresBase.getSelectedHighScores_0()
                    if ((-not [JR]::eq($highScores, [NullHighScoresSingletonFactory]::getInstance_0()))) {
                        $highScoresBase.selectHighScores_0()
                        $this.gameCanvas.getRealHighScoresPaintable_0().setHighScores_1($highScores)
                        $this.gameCanvas.setGameState_1($this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
                        $this.gameCanvas.setHighScoresPaintable_1($this.gameCanvas.getRealHighScoresPaintable_0())
                    }
                } elseif (([JR]::eq($this.gameCanvas.getGameState_0(), $this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE))) {
                    $this.gameCanvas.setGameState_1($this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
                    $this.gameCanvas.setHighScoresPaintable_1([NullPaintable]::getInstance_0())
                }
            }
        }
    }
}


