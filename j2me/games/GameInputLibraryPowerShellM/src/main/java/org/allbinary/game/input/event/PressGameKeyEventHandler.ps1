# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class PressGameKeyEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $instance = $null

    static PressGameKeyEventHandler() {
        [PressGameKeyEventHandler]::instance = [PressGameKeyEventHandler]::new().jinit_PressGameKeyEventHandler_0()
    }

    [void] initFields_PressGameKeyEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [PressGameKeyEventHandler]::instance
        return $null
    }
    [object] jinit_PressGameKeyEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_PressGameKeyEventHandler()
        return $this
    }
    [void] addListener_1($playerGameInput) {
        if ((-not $this.list.contains_1($playerGameInput))) {
            $this.list.add_1($playerGameInput)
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
                $playerGameInput = $this.list.objectArray[$index]
                $playerGameInput.onPressGameKeyEvent_1($eventObject)
            } catch {
                $jcaughtN67802 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67802, [Exception])) {
                    $e = $jcaughtN67802
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67802
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $pressGameKeyEventListenerInterface = ($eventListenerInterface)
        $pressGameKeyEventListenerInterface.onPressGameKeyEvent_1($eventObject)
    }
}


