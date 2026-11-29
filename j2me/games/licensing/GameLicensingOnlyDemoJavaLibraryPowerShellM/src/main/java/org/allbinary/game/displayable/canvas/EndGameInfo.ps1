# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class EndGameInfo : JObject {
    [object] $NORMAL_GAME_OVER_WIN = $null
    [object] $TEASER_DEMO_GAME_END_LAST_LEVEL = $null
    [object] $TEASER_DEMO_GAME_END = $null
    [object] $gameOverStr = $null
    [object] $winStr = $null

    [void] initFields_EndGameInfo() {
        $this.NORMAL_GAME_OVER_WIN = 'You Won'
        $this.TEASER_DEMO_GAME_END_LAST_LEVEL = 'End of Demo.'
        $this.TEASER_DEMO_GAME_END = 'Demo Game Over.'
        $this.gameOverStr = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.winStr = $this.gameOverStr
    }

    [object] jinit_EndGameInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_EndGameInfo()
        return $this
    }
    [void] update_2($gameInfo, $myCanvas) {
        if ($gameInfo.isLastLevel_0()) {
            $this.setWinStr_1($this.TEASER_DEMO_GAME_END_LAST_LEVEL)
            $this.setGameOverStr_1($this.TEASER_DEMO_GAME_END_LAST_LEVEL)
        } else {
            $this.setWinStr_1($this.NORMAL_GAME_OVER_WIN)
            $this.setGameOverStr_1($this.TEASER_DEMO_GAME_END)
        }
    }
    [object] getGameOverStr_0() {
        return $this.gameOverStr
        return $null
    }
    [void] setGameOverStr_1($gameOverStr_l) {
        $this.gameOverStr = $gameOverStr_l
    }
    [object] getWinStr_0() {
        return $this.winStr
        return $null
    }
    [void] setWinStr_1($winStr_l) {
        $this.winStr = $winStr_l
    }
}


