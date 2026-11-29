# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory : JObject {
    [object] $NO_DESCRIPTION = $null
    [object] $INIT_SERVER = $null
    [object] $LOBBY_SERVER = $null
    [object] $GAME_SERVER = $null
    [object] $GAME_SIMULATOR = $null
    [object] $CUSTOM_TYPES = $null
    static [object] $instance = $null

    static LogConfigTypeFactory() {
        [LogConfigTypeFactory]::instance = [LogConfigTypeFactory]::new().jinit_LogConfigTypeFactory_0()
    }

    [void] initFields_LogConfigTypeFactory() {
        $this.NO_DESCRIPTION = 'No Description'
        $this.INIT_SERVER = [LogConfigType]::new().jinit_LogConfigType_2('Init Server', $this.NO_DESCRIPTION)
        $this.LOBBY_SERVER = [LogConfigType]::new().jinit_LogConfigType_2('Lobby Server', $this.NO_DESCRIPTION)
        $this.GAME_SERVER = [LogConfigType]::new().jinit_LogConfigType_2('Game Server', $this.NO_DESCRIPTION)
        $this.GAME_SIMULATOR = [LogConfigType]::new().jinit_LogConfigType_2('Game Simulator', $this.NO_DESCRIPTION)
        $this.CUSTOM_TYPES = [LogConfigType]::new().jinit_LogConfigType_2('Custom Types', $this.NO_DESCRIPTION)
    }
    static [object] getInstance_0() {
        return [LogConfigTypeFactory]::instance
        return $null
    }
    [object] jinit_LogConfigTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigTypeFactory()
        [LogConfigTypes]::LOGGING.add_1($this.INIT_SERVER)
        return $this
    }
}


