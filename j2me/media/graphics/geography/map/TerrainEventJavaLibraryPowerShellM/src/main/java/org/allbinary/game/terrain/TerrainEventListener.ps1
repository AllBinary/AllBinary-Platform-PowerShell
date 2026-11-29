# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class TerrainEventListener : JObject {
    static [string] $jinterfaces = ' TerrainEventListenerInterface '
    [object] $list = $null

    [void] initFields_TerrainEventListener() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_TerrainEventListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_TerrainEventListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onTerrainEvent_1($terrainEvent) {
        $this.list.clear_0()
        $this.list.add_1($terrainEvent)
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


