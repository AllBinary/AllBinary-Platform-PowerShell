# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class MultiPlayerGameFeatureFactory : JObject {
    static [object] $instance = $null

    static MultiPlayerGameFeatureFactory() {
        [MultiPlayerGameFeatureFactory]::instance = [MultiPlayerGameFeatureFactory]::new().jinit_MultiPlayerGameFeatureFactory_0()
    }

    [void] initFields_MultiPlayerGameFeatureFactory() {
    }
    static [object] getInstance_0() {
        return [MultiPlayerGameFeatureFactory]::instance
        return $null
    }
    [object] jinit_MultiPlayerGameFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MultiPlayerGameFeatureFactory()
        return $this
    }
    [void] addCommands_1($anyType) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $canvas = $anyType
        $canvas.addCommand_1($gameCommandsFactory.QUIT_COMMAND)
    }
}


