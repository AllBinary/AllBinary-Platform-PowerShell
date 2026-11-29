# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class DemoGameMidletEvent : AllBinaryEventObject {
    [object] $demoGameMidletState = $null

    [void] initFields_DemoGameMidletEvent() {
    }
    [object] jinit_DemoGameMidletEvent_2($anyType, $demoGameMidletState_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_DemoGameMidletEvent()
        $this.demoGameMidletState = $demoGameMidletState_l
        return $this
    }
    [void] init_1($anyType) {
        $this.setSource_1($anyType)
    }
    [void] setDemoGameMidletState_1($demoGameMidletState_l) {
        $this.demoGameMidletState = $demoGameMidletState_l
    }
    [object] getDemoGameMidletState_0() {
        return $this.demoGameMidletState
        return $null
    }
}


