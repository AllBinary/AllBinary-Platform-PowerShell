# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class TerrainEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $hashtable = $null

    static TerrainEventHandler() {
        [TerrainEventHandler]::hashtable = [StdUtil]::getInstance_0().NULL_TABLE
    }

    [void] initFields_TerrainEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [void] init_0() {
        [TerrainEventHandler]::hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    static [object] getInstance_1($anyType) {
        $eventHandlerCanBeNull = [TerrainEventHandler]::hashtable.get_1($anyType)
        if (([JR]::isNull($eventHandlerCanBeNull))) {
            $eventHandlerCanBeNull = [TerrainEventHandler]::new().jinit_TerrainEventHandler_0()
            [TerrainEventHandler]::hashtable.put_2($anyType, $eventHandlerCanBeNull)
        }
        return $eventHandlerCanBeNull
        return $null
    }
    [object] jinit_TerrainEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_TerrainEventHandler()
        return $this
    }
    [void] addListener_1($terrainEventListener) {
        if ((-not $this.list.contains_1($terrainEventListener))) {
            $this.list.add_1($terrainEventListener)
        }
    }
    [void] removeAllListeners_0() {
        $this.list.clear_0()
        ([BasicEventHandler]$this).removeAllListeners_0()
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.list.remove_1($eventListenerInterface)
        ([BasicEventHandler]$this).removeListener_1($eventListenerInterface)
    }
    [void] fireEvent_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $terrainEventListener = $this.list.get_1($index)
                $terrainEventListener.onTerrainEvent_1($eventObject)
            } catch {
                $jcaughtN67797 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67797, [Exception])) {
                    $e = $jcaughtN67797
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67797
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $terrainEventListenerInterface = $eventListenerInterface
        $terrainEventListenerInterface.onTerrainEvent_1($eventObject)
    }
}


