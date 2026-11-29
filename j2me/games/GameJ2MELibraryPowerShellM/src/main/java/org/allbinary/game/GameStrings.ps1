# Generated Code Do Not Modify
# package org.allbinary.game

class GameStrings : JObject {
    [object] $PROCESS_TICK = $null
    [object] $ON_GAME_INITIALIZED = $null
    [object] $UPDATESURFACE = $null
    [object] $ON_SET_DISPLAYABLE = $null
    [object] $UNPAUSE = $null
    [object] $TOGGLE_MENU = $null
    [object] $SET_GAME_OVER = $null
    [object] $GAME_STATE = $null
    [object] $SET_GAME_STATE = $null
    [object] $STOP_GAME_CANVAS_RUNNABLE_INTERFACE = $null
    static [object] $instance = $null

    static GameStrings() {
        [GameStrings]::instance = [GameStrings]::new().jinit_GameStrings_0()
    }

    [void] initFields_GameStrings() {
        $this.PROCESS_TICK = 'processTick'
        $this.ON_GAME_INITIALIZED = 'onGameInitialized'
        $this.UPDATESURFACE = 'updateSurface'
        $this.ON_SET_DISPLAYABLE = 'onSetDisplayable'
        $this.UNPAUSE = 'unPause'
        $this.TOGGLE_MENU = 'toggleMenu'
        $this.SET_GAME_OVER = 'setGameOver'
        $this.GAME_STATE = 'Game State: '
        $this.SET_GAME_STATE = 'setGameState'
        $this.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = 'stopGameCanvasRunnableInterface'
    }

    [object] jinit_GameStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [GameStrings]::instance
        return $null
    }
}


