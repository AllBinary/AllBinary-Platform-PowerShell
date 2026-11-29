# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event

class BuildingEventHandler : BasicEventHandler {
    static [object] $eventHandler = $null

    static BuildingEventHandler() {
        [BuildingEventHandler]::eventHandler = [BuildingEventHandler]::new().jinit_BuildingEventHandler_0()
    }

    [void] initFields_BuildingEventHandler() {
    }
    [object] jinit_BuildingEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_BuildingEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [BuildingEventHandler]::eventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $buildingEventListenerInterface = ($eventListenerInterface)
        $buildingEventListenerInterface.onBuildingEvent_1($eventObject)
    }
}


