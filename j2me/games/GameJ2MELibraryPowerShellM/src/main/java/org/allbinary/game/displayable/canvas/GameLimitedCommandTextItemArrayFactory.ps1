# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameLimitedCommandTextItemArrayFactory : JObject {
    [object] $commandTextItemArrayFactory = $null
    static [object] $instance = $null

    static GameLimitedCommandTextItemArrayFactory() {
        [GameLimitedCommandTextItemArrayFactory]::instance = [GameLimitedCommandTextItemArrayFactory]::new().jinit_GameLimitedCommandTextItemArrayFactory_0()
    }

    [void] initFields_GameLimitedCommandTextItemArrayFactory() {
        $this.commandTextItemArrayFactory = [CommandTextItemArrayFactory]::new().jinit_CommandTextItemArrayFactory_1([LimitCommandsVisitor]::new().jinit_LimitCommandsVisitor_0())
    }

    [object] jinit_GameLimitedCommandTextItemArrayFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameLimitedCommandTextItemArrayFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameLimitedCommandTextItemArrayFactory]::instance
        return $null
    }
    [object] getCommandTextItemArrayFactory_0() {
        return $this.commandTextItemArrayFactory
        return $null
    }
}


