# Generated Code Do Not Modify
# package org.allbinary.layer.event

class LayerManagerEventHandler : BasicEventHandler {
    [object] $list = $null
    [object] $CREATE = $null
    [object] $DELETE = $null
    static [object] $instance = $null

    static LayerManagerEventHandler() {
        [LayerManagerEventHandler]::instance = [LayerManagerEventHandler]::new().jinit_LayerManagerEventHandler_0()
    }

    [void] initFields_LayerManagerEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.CREATE = 'Create'
        $this.DELETE = 'Delete'
    }
    static [object] getInstance_0() {
        return [LayerManagerEventHandler]::instance
        return $null
    }
    [object] jinit_LayerManagerEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_LayerManagerEventHandler()
        return $this
    }
    [void] addListener_1($layerManagerEventListener) {
        if ((-not $this.list.contains_1($layerManagerEventListener))) {
            $this.list.add_1($layerManagerEventListener)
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
                $layerManagerEventListener = $this.list.objectArray[$index]
                $layerManagerEventListener.onCreateLayerManagerEvent_1($eventObject)
            } catch {
                $jcaughtN67919 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67919, [Exception])) {
                    $e = $jcaughtN67919
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67919
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] fireDeleteEvent_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $layerManagerEventListener = $this.list.objectArray[$index]
                $layerManagerEventListener.onDeleteLayerManagerEvent_1($eventObject)
            } catch {
                $jcaughtN68411 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68411, [Exception])) {
                    $e = $jcaughtN68411
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68411
                }
            }
        }
        $eventListenerInterfaceList_l = $this.eventListenerInterfaceList
        $eventListenerInterface = $null
        $layerManagerEventListenerInterface = $null
        $listenerIndex = 0
        while (($listenerIndex -lt $eventListenerInterfaceList_l.size_0())) {
            try {
                $eventListenerInterface = $eventListenerInterfaceList_l.objectArray[$listenerIndex]
                $layerManagerEventListenerInterface = ($eventListenerInterface)
                $layerManagerEventListenerInterface.onDeleteLayerManagerEvent_1($eventObject)
            } catch {
                $jcaughtN68853 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68853, [Exception])) {
                    $e = $jcaughtN68853
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68853
                }
            }
            $listenerIndex++
        }
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $layerManagerEventListenerInterface = ($eventListenerInterface)
        $layerManagerEventListenerInterface.onCreateLayerManagerEvent_1($eventObject)
    }
}


