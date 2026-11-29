# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class NullGameCanvasRunnable : JObject {
    static [string] $jinterfaces = ' GameCanvasRunnableInterface '
    [object] $gameStateFactory = $null
    static [object] $NULL_GAME_CANVAS_RUNNABLE = $null

    static NullGameCanvasRunnable() {
        [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE = [NullGameCanvasRunnable]::new().jinit_NullGameCanvasRunnable_0()
    }

    [void] initFields_NullGameCanvasRunnable() {
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
    }

    [object] jinit_NullGameCanvasRunnable_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullGameCanvasRunnable()
        return $this
    }
    [object] getTitle_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] isInitialized_0() {
        return $false
        return $null
    }
    [object] isPaused_0() {
        return $false
        return $null
    }
    [void] unPause_0() {
    }
    [void] pause_0() {
    }
    [object] isHighScoreSubmitted_0() {
        return $false
        return $null
    }
    [void] setHighScoreSubmitted_1($highScoreSubmitted) {
    }
    [void] processGameOver_0() {
    }
    [object] isGameOver_0() {
        return $false
        return $null
    }
    [void] initCommands_1($cmdListener) {
    }
    [object] getCurrentStateHashtable_0() {
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
    [object] getLoadStateHashtable_0() {
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
    [void] setLoadStateHashtable_1($hashtable) {
    }
    [object] getType_0() {
        return [JR]::i32(-1)
        return $null
    }
    [void] setGameState_1($gameState) {
    }
    [object] getGameState_0() {
        return $this.gameStateFactory.NO_GAME_STATE
        return $null
    }
    [void] itemStateChanged_1($item) {
    }
    [void] paint_1($graphics) {
    }
    [void] paintThreed_1($graphics) {
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
    [void] setRunning_1($isRunning) {
    }
    [void] setThread_1($thread) {
    }
    [void] run_0() {
    }
}


