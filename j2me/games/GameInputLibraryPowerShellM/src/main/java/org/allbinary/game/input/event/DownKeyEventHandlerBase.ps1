# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class DownKeyEventHandlerBase : BasicEventHandler {
    [object] $list = $null
    static [object] $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: '
    static [object] $LISTENER_LABEL = ' PlayerGameInput Listener: '

    [void] initFields_DownKeyEventHandlerBase() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_DownKeyEventHandlerBase_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_DownKeyEventHandlerBase()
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
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        $this.list.remove_1($eventListenerInterface)
        ([BasicEventHandler]$this).removeListenerSingleThreaded_1($eventListenerInterface)
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.list.remove_1($eventListenerInterface)
        ([BasicEventHandler]$this).removeListener_1($eventListenerInterface)
    }
    [void] fireEventI_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $playerGameInput = $this.list.objectArray[$index]
                $playerGameInput.onDownKey_1($eventObject)
            } catch {
                $jcaughtN67826 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67826, [Exception])) {
                    $e = $jcaughtN67826
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67826
                }
            }
        }
        $index = 0
        $eventListenerInterface = $null
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $this.processI_2($eventObject, $eventListenerInterface)
            } catch {
                $jcaughtN68185 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68185, [Exception])) {
                    $e = $jcaughtN68185
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68185
                }
            }
            $index++
        }
    }
    [void] fireEventForGameKeyEvent_1($eventObject) {
        $size = $this.list.size_0()
        $index = $size
        for (; ((--$index) -ge 0); ) {
            try {
                $playerGameInput = $this.list.objectArray[$index]
                $playerGameInput.onDownKeyEvent_1($eventObject)
            } catch {
                $jcaughtN68576 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68576, [Exception])) {
                    $e = $jcaughtN68576
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68576
                }
            }
        }
        $index = 0
        $eventListenerInterface = $null
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $this.processEvent_2($eventObject, $eventListenerInterface)
            } catch {
                $jcaughtN68920 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68920, [Exception])) {
                    $e = $jcaughtN68920
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68920
                }
            }
            $index++
        }
    }
    [void] processI_2($eventObject, $eventListenerInterface) {
        $downKeyEventListenerInterface = $eventListenerInterface
        $downKeyEventListenerInterface.onDownKey_1($eventObject)
    }
    [void] processEvent_2($eventObject, $eventListenerInterface) {
        $downKeyEventListenerInterface = $eventListenerInterface
        $downKeyEventListenerInterface.onDownKeyEvent_1($eventObject)
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicEventHandler]$this).toString_0())
        $stringBuffer.append_1([DownKeyEventHandlerBase]::TOTAL_LISTENERS)
        $stringBuffer.appendint_1($this.list.size_0())
        $eventListenerInterface = $null
        $index = 0
        for (; ($index -lt $this.list.size_0()); $index++) {
            try {
                $eventListenerInterface = $this.list.get_1($index)
                $stringBuffer.append_1([DownKeyEventHandlerBase]::LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN69874 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN69874, [Exception])) {
                    $e = $jcaughtN69874
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN69874
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


