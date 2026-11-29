# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event

class LocalPlayerBuildingEventHandler : BasicEventHandler {
    static [object] $eventHandler = $null

    static LocalPlayerBuildingEventHandler() {
        [LocalPlayerBuildingEventHandler]::eventHandler = [LocalPlayerBuildingEventHandler]::new().jinit_LocalPlayerBuildingEventHandler_0()
    }

    [void] initFields_LocalPlayerBuildingEventHandler() {
    }
    [object] jinit_LocalPlayerBuildingEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_LocalPlayerBuildingEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [LocalPlayerBuildingEventHandler]::eventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $buildingEventListenerInterface = ($eventListenerInterface)
        $buildingEventListenerInterface.onBuildingEvent_1($eventObject)
    }
}


