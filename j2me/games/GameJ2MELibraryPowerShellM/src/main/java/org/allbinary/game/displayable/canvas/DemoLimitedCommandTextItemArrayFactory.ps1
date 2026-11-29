# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoLimitedCommandTextItemArrayFactory : JObject {
    [object] $commandTextItemArrayFactory = $null
    static [object] $instance = $null

    static DemoLimitedCommandTextItemArrayFactory() {
        [DemoLimitedCommandTextItemArrayFactory]::instance = [DemoLimitedCommandTextItemArrayFactory]::new().jinit_DemoLimitedCommandTextItemArrayFactory_0()
    }

    [void] initFields_DemoLimitedCommandTextItemArrayFactory() {
        $this.commandTextItemArrayFactory = [CommandTextItemArrayFactory]::new().jinit_CommandTextItemArrayFactory_1([LimitCommandsVisitor]::new().jinit_LimitCommandsVisitor_0())
    }

    [object] jinit_DemoLimitedCommandTextItemArrayFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DemoLimitedCommandTextItemArrayFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [DemoLimitedCommandTextItemArrayFactory]::instance
        return $null
    }
    [object] getCommandTextItemArrayFactory_0() {
        return $this.commandTextItemArrayFactory
        return $null
    }
}


