# Generated Code Do Not Modify
# package org.allbinary.view.event

class ViewPositionEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $SINGLETON = $null

    static ViewPositionEventHandler() {
        [ViewPositionEventHandler]::SINGLETON = [ViewPositionEventHandler]::new().jinit_ViewPositionEventHandler_0()
    }

    [void] initFields_ViewPositionEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [ViewPositionEventHandler]::SINGLETON
        return $null
    }
    [object] jinit_ViewPositionEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ViewPositionEventHandler()
        return $this
    }
    [void] addListener_1($layerInterface) {
        if ((-not $this.list.contains_1($layerInterface))) {
            $this.list.add_1($layerInterface)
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
                $layerInterface = $this.list.objectArray[$index]
                $layerInterface.onChangeEvent_1($eventObject)
            } catch {
                $jcaughtN69694 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN69694, [Exception])) {
                    $e = $jcaughtN69694
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN69694
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $viewPositionEventListenerInterface = ($eventListenerInterface)
        $viewPositionEventListenerInterface.onChangeEvent_1($eventObject)
    }
}


