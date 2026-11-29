# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class GameInitializedEvent : AllBinaryEventObject {
    [object] $resourceLoadingLevel = $null
    [object] $level = 0

    [void] initFields_GameInitializedEvent() {
        $this.resourceLoadingLevel = [ResourceLoadingLevelFactory]::getInstance_0().LEVEL
    }
    [object] jinit_GameInitializedEvent_1($anyType) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_GameInitializedEvent()
        return $this
    }
    [void] setLevel_1($level_l) {
        $this.level = $level_l
        $this.resourceLoadingLevel = [ResourceLoadingLevelFactory]::getInstance_0().LEVEL
    }
    [object] getLevel_0() {
        return $this.level
        return $null
    }
    [void] setResourceLoadingLevel_1($resourceLoadingLevel_l) {
        $this.resourceLoadingLevel = $resourceLoadingLevel_l
        $this.level = $this.resourceLoadingLevel.getLevel_0()
    }
    [object] getResourceLoadingLevel_0() {
        return $this.resourceLoadingLevel
        return $null
    }
}


