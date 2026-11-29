# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class DemoGameMidletStateFactory : JObject {
    [object] $NONE = $null
    [object] $START_DEMO = $null
    [object] $START_GAME = $null
    [object] $START_INPUT_MAPPING = $null
    static [object] $STATE = $null

    static DemoGameMidletStateFactory() {
        [DemoGameMidletStateFactory]::STATE = [DemoGameMidletStateFactory]::new().jinit_DemoGameMidletStateFactory_0()
    }

    [void] initFields_DemoGameMidletStateFactory() {
        $this.NONE = [DemoGameMidletState]::new().jinit_DemoGameMidletState_0()
        $this.START_DEMO = [DemoGameMidletState]::new().jinit_DemoGameMidletState_0()
        $this.START_GAME = [DemoGameMidletState]::new().jinit_DemoGameMidletState_0()
        $this.START_INPUT_MAPPING = [DemoGameMidletState]::new().jinit_DemoGameMidletState_0()
    }
    [object] jinit_DemoGameMidletStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DemoGameMidletStateFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [DemoGameMidletStateFactory]::STATE
        return $null
    }
}


