# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event

class WaypointEventHandlerFactory : JObject {
    static [object] $eventHandlerArray = $null

    static WaypointEventHandlerFactory() {
        [WaypointEventHandlerFactory]::eventHandlerArray = [object[]]@([WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0(), [WaypointEventHandler]::new().jinit_WaypointEventHandler_0())
    }

    [void] initFields_WaypointEventHandlerFactory() {
    }

    [object] jinit_WaypointEventHandlerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WaypointEventHandlerFactory()
        return $this
    }
    static [object] getInstance_1($groupInterface) {
        $groupId = $groupInterface.getGroupId_0()
        return [WaypointEventHandlerFactory]::eventHandlerArray[$groupId]
        return $null
    }
    static [void] removeAll_0() {
        $index = [JR]::i32([WaypointEventHandlerFactory]::eventHandlerArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [WaypointEventHandlerFactory]::eventHandlerArray[$index].removeAllListeners_0()
        }
    }
}


