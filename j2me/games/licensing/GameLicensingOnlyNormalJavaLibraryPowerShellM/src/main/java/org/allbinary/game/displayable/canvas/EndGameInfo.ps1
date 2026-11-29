# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class EndGameInfo : JObject {
    [object] $NORMAL_GAME_OVER = $null
    [object] $NORMAL_GAME_OVER_WIN = $null
    [object] $gameOverStr = $null
    [object] $winStr = $null

    [void] initFields_EndGameInfo() {
        $this.NORMAL_GAME_OVER = 'Game Over'
        $this.NORMAL_GAME_OVER_WIN = 'You Won'
        $this.gameOverStr = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.winStr = $this.gameOverStr
    }
    [object] jinit_EndGameInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_EndGameInfo()
        return $this
    }
    [void] update_2($gameInfo, $myCanvas) {
        $this.setGameOverStr_1($this.NORMAL_GAME_OVER)
        $this.setWinStr_1($this.NORMAL_GAME_OVER_WIN)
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


