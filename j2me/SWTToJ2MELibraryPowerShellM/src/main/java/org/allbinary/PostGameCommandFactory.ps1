# Generated Code Do Not Modify
# package org.allbinary

class PostGameCommandFactory : JObject {
    static [object] $instance = $null

    static PostGameCommandFactory() {
        [PostGameCommandFactory]::instance = [PostGameCommandFactory]::new().jinit_PostGameCommandFactory_0()
    }

    [void] initFields_PostGameCommandFactory() {
    }

    [object] jinit_PostGameCommandFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PostGameCommandFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PostGameCommandFactory]::instance
        return $null
    }
    [void] addCommands_1($canvas) {
        [MultiPlayerGameFeatureFactory]::getInstance_0().addCommands_1($canvas)
    }
}


