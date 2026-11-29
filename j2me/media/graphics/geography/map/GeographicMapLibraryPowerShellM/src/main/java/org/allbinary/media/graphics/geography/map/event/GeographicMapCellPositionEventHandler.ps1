# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $instance = $null

    static GeographicMapCellPositionEventHandler() {
        [GeographicMapCellPositionEventHandler]::instance = [GeographicMapCellPositionEventHandler]::new().jinit_GeographicMapCellPositionEventHandler_0()
    }

    [void] initFields_GeographicMapCellPositionEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [GeographicMapCellPositionEventHandler]::instance
        return $null
    }
    [object] jinit_GeographicMapCellPositionEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GeographicMapCellPositionEventHandler()
        return $this
    }
    [void] addListener_1($miniMapLayer) {
        if ((-not $this.list.contains_1($miniMapLayer))) {
            $this.list.add_1($miniMapLayer)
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
                $miniMapLayer = $this.list.get_1($index)
                $miniMapLayer.onGeographicMapCellPositionEvent_1($eventObject)
            } catch {
                $jcaughtN70520 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70520, [Exception])) {
                    $e = $jcaughtN70520
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN70520
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] fireRemoveEvent_1($eventObject) {
        $list_l = $this.eventListenerInterfaceList
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $miniMapLayer = $this.list.get_1($index)
                $miniMapLayer.onRemoveGeographicMapCellPositionEvent_1($eventObject)
            } catch {
                $jcaughtN70959 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70959, [Exception])) {
                    $e = $jcaughtN70959
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN70959
                }
            }
        }
        $eventListenerInterface = $null
        $geographicMapCellPositionEventListenerInterface = $null
        $size = $list_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            try {
                $eventListenerInterface = $list_l.get_1($index)
                $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface)
                $geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent_1($eventObject)
            } catch {
                $jcaughtN71367 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71367, [Exception])) {
                    $e = $jcaughtN71367
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN71367
                }
            }
        }
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface)
        $geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent_1($eventObject)
    }
}


