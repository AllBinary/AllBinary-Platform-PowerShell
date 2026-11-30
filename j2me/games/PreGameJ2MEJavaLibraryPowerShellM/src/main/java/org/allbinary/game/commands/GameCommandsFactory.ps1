# Generated Code Do Not Modify
# package org.allbinary.game.commands

class GameCommandsFactory : JObject {
    [object] $TOGGLE_FULLSCREEN = $null
    [object] $TOGGLE_KEYBOARD = $null
    [object] $SET_MENU_DISPLAYABLE = $null
    [object] $APPLICATION_UPDATE = $null
    [object] $DISPLAY_ABOUT = $null
    [object] $OPEN_WEB_URL = $null
    [object] $CLOSE_OPTIONS = $null
    [object] $DISPLAY_OPTIONS = $null
    [object] $START_TRACE = $null
    [object] $STOP_TRACE = $null
    [object] $DEFAULT_OPTIONS = $null
    [object] $SHOW_GAME_CANVAS = $null
    [object] $CLOSE_AND_SHOW_GAME_CANVAS = $null
    [object] $QUIT_COMMAND = $null
    [object] $RESTART_COMMAND = $null
    [object] $DISPLAY_SAVE_FORM = $null
    [object] $SAVE = $null
    [object] $DISPLAY_LOAD_FORM = $null
    [object] $LOAD_FILE = $null
    [object] $DELETE_FILE = $null
    [object] $EXIT_COMMAND = $null
    [object] $EXIT_WITHOUT_PROGRESS_COMMAND = $null
    [object] $START_COMMAND = $null
    [object] $CONTINUE_COMMAND = $null
    [object] $SELECT_COMMAND = $null
    [object] $FEATURE_UPDATE = $null
    [object] $BUY_COMMAND = $null
    static [object] $instance = $null

    static GameCommandsFactory() {
        [GameCommandsFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameCommandsFactory() {
        $this.TOGGLE_FULLSCREEN = [JCommand]::new().jinit_JCommand_4('Toggle FullScreen', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.TOGGLE_KEYBOARD = [JCommand]::new().jinit_JCommand_4('Keyboard', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.SET_MENU_DISPLAYABLE = [JCommand]::new().jinit_JCommand_4('Set Menu Displayable', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.APPLICATION_UPDATE = [JCommand]::new().jinit_JCommand_4([CommonStrings]::getInstance_0().UPDATE, [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.DISPLAY_ABOUT = [JCommand]::new().jinit_JCommand_4([CanvasStrings]::getInstance_0().ABOUT, [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
        $this.OPEN_WEB_URL = [JCommand]::new().jinit_JCommand_4('Open Web URL', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
        $this.CLOSE_OPTIONS = [JCommand]::new().jinit_JCommand_4('Back', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.DISPLAY_OPTIONS = [JCommand]::new().jinit_JCommand_4([CanvasStrings]::getInstance_0().OPTIONS, [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
        $this.START_TRACE = [JCommand]::new().jinit_JCommand_4('Start Trace', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.STOP_TRACE = [JCommand]::new().jinit_JCommand_4('Stop Trace', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.DEFAULT_OPTIONS = [JCommand]::new().jinit_JCommand_4('Default', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.SHOW_GAME_CANVAS = [JCommand]::new().jinit_JCommand_4('Back to Game', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.CLOSE_AND_SHOW_GAME_CANVAS = [JCommand]::new().jinit_JCommand_4('Back', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.QUIT_COMMAND = [JCommand]::new().jinit_JCommand_4('Quit', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::STOP, 1)
        $this.RESTART_COMMAND = [JCommand]::new().jinit_JCommand_4('Restart', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 0)
        $this.DISPLAY_SAVE_FORM = [JCommand]::new().jinit_JCommand_4('Save To', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 3)
        $this.SAVE = [JCommand]::new().jinit_JCommand_4('Save', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 3)
        $this.DISPLAY_LOAD_FORM = [JCommand]::new().jinit_JCommand_4('Load', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 3)
        $this.LOAD_FILE = [JCommand]::new().jinit_JCommand_4('Load File', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 3)
        $this.DELETE_FILE = [JCommand]::new().jinit_JCommand_4('Delete File', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.EXIT_COMMAND = [JCommand]::new().jinit_JCommand_4('Exit', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::EXIT, 2)
        $this.EXIT_WITHOUT_PROGRESS_COMMAND = [JCommand]::new().jinit_JCommand_4('Exit Without Progress', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::EXIT, 2)
        $this.START_COMMAND = [JCommand]::new().jinit_JCommand_4([CommonStrings]::getInstance_0().START, [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.CONTINUE_COMMAND = [JCommand]::new().jinit_JCommand_4('Continue', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.SELECT_COMMAND = [JCommand]::new().jinit_JCommand_4('Select', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.FEATURE_UPDATE = [JCommand]::new().jinit_JCommand_4('Feature Update', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.BUY_COMMAND = [JCommand]::new().jinit_JCommand_4('BUY', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameCommandsFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameCommandsFactory]::instance = [GameCommandsFactory]::new().jinit_GameCommandsFactory_0()
        }
        return [GameCommandsFactory]::instance
        return $null
    }
    [object] jinit_GameCommandsFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameCommandsFactory()
        return $this
    }
}


