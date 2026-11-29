# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class GameFeatureEvent : AllBinaryEventObject {
    [object] $whatChanged = $null

    [void] initFields_GameFeatureEvent() {
    }
    [object] jinit_GameFeatureEvent_2($anyType, $whatChanged_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_GameFeatureEvent()
        $this.whatChanged = $whatChanged_l
        return $this
    }
    [object] getWhatChanged_0() {
        return $this.whatChanged
        return $null
    }
    [object] getGameOption_0() {
        return $this.getSource_0()
        return $null
    }
}


