# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class UpKeyEventHandlerBase : BasicEventHandler {
    [object] $list = $null
    static [object] $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: '
    static [object] $LISTENER_LABEL = ' PlayerGameInput Listener: '

    [void] initFields_UpKeyEventHandlerBase() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_UpKeyEventHandlerBase_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_UpKeyEventHandlerBase()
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
    [void] fireEventForInteger_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $playerGameInput = $this.list.objectArray[$index]
                $playerGameInput.onUpKeyEvent_1($eventObject)
            } catch {
                $jcaughtN67650 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67650, [Exception])) {
                    $e = $jcaughtN67650
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67650
                }
            }
        }
        $index = 0
        $eventListenerInterface = $null
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $this.processForInteger_2($eventObject, $eventListenerInterface)
            } catch {
                $jcaughtN68005 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68005, [Exception])) {
                    $e = $jcaughtN68005
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68005
                }
            }
            $index++
        }
    }
    [void] processForInteger_2($eventObject, $eventListenerInterface) {
        $upKeyEventListenerInterface = $eventListenerInterface
        $upKeyEventListenerInterface.onUpKeyEvent_1($eventObject)
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicEventHandler]$this).toString_0())
        $stringBuffer.append_1([UpKeyEventHandlerBase]::TOTAL_LISTENERS)
        $stringBuffer.appendint_1($this.list.size_0())
        $index = 0
        for (; ($index -lt $this.list.size_0()); $index++) {
            try {
                $eventListenerInterface = $this.list.get_1($index)
                $stringBuffer.append_1([UpKeyEventHandlerBase]::LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN68760 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68760, [Exception])) {
                    $e = $jcaughtN68760
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN68760
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


