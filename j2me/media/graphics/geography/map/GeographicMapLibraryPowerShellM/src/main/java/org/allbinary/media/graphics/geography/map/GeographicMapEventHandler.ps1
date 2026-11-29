# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $instance = $null

    static GeographicMapEventHandler() {
        [GeographicMapEventHandler]::instance = [GeographicMapEventHandler]::new().jinit_GeographicMapEventHandler_0()
    }

    [void] initFields_GeographicMapEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [GeographicMapEventHandler]::instance
        return $null
    }
    [object] jinit_GeographicMapEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GeographicMapEventHandler()
        return $this
    }
    [void] addListener_1($gameLayer) {
        if ((-not $this.list.contains_1($gameLayer))) {
            $this.list.add_1($gameLayer)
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
    [void] fireEvent_0() {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $gameLayer = $this.list.get_1($index)
                $gameLayer.move_0()
            } catch {
                $jcaughtN69969 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN69969, [Exception])) {
                    $e = $jcaughtN69969
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN69969
                }
            }
        }
    }
}


