# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInputStrings : JObject {
    [object] $PROCESS_INPUT = $null
    [object] $KEY_PRESSED = $null
    [object] $KEY_RELEASED = $null
    [object] $KEY_REPEATED = $null
    [object] $ON_PRESS_GAME_KEY = $null
    [object] $ON_DOWN_GAME_KEY = $null
    [object] $ON_UP_GAME_KEY = $null
    [object] $NO_KEY = $null
    [object] $ADD_KEY_EVENT = $null
    [object] $REMOVE_KEY_EVENT = $null
    [object] $STRAFE_LEFT = $null
    [object] $STRAFE_RIGHT = $null
    [object] $PROCESS_MOTION_INPUT = $null
    [object] $UDPATE_CURRENT_TOUCH_INPUT_FACTORY = $null
    [object] $ENABLE_PLAYER_GAME_INPUTS = $null
    [object] $ENABLE_PLAYER_GAME_INPUT = $null
    static [object] $instance = $null

    static GameInputStrings() {
        [GameInputStrings]::instance = [GameInputStrings]::new().jinit_GameInputStrings_0()
    }

    [void] initFields_GameInputStrings() {
        $this.PROCESS_INPUT = 'processInput'
        $this.KEY_PRESSED = 'keyPressed'
        $this.KEY_RELEASED = 'keyReleased'
        $this.KEY_REPEATED = 'keyRepeated'
        $this.ON_PRESS_GAME_KEY = 'onPressGameKeyEvent'
        $this.ON_DOWN_GAME_KEY = 'onDownGameKeyEvent'
        $this.ON_UP_GAME_KEY = 'onUpGameKeyEvent'
        $this.NO_KEY = 'Key Code Not Mapped For Game: '
        $this.ADD_KEY_EVENT = 'addGameKeyEvent'
        $this.REMOVE_KEY_EVENT = 'removeGameKeyEvent'
        $this.STRAFE_LEFT = 'strafeLeft'
        $this.STRAFE_RIGHT = 'strafeRight'
        $this.PROCESS_MOTION_INPUT = 'processMotionInput'
        $this.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = 'updateCurrentTouchInputFactory'
        $this.ENABLE_PLAYER_GAME_INPUTS = 'Enabling PlayerGameInputs: '
        $this.ENABLE_PLAYER_GAME_INPUT = 'Enabling PlayerGameInput: '
    }

    [object] jinit_GameInputStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInputStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [GameInputStrings]::instance
        return $null
    }
}


