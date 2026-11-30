# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class UpGameKeyEventHandlerBase : BasicEventHandler {
    [object] $list = $null
    static [object] $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: '
    static [object] $LISTENER_LABEL = ' PlayerGameInput Listener: '

    [void] initFields_UpGameKeyEventHandlerBase() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_UpGameKeyEventHandlerBase_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_UpGameKeyEventHandlerBase()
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
    [void] fireEvent_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $playerGameInput = $this.list.objectArray[$index]
                $playerGameInput.onUpGameKeyEvent_1($eventObject)
            } catch {
                $jcaughtN67825 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67825, [Exception])) {
                    $e = $jcaughtN67825
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67825
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $upGameKeyEventListenerInterface = $eventListenerInterface
        $upGameKeyEventListenerInterface.onUpGameKeyEvent_1($eventObject)
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.list.size_0()
        $stringBuffer.append_1(([BasicEventHandler]$this).toString_0())
        $stringBuffer.append_1([UpGameKeyEventHandlerBase]::TOTAL_LISTENERS)
        $stringBuffer.appendint_1($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            try {
                $eventListenerInterface = $this.list.get_1($index)
                $stringBuffer.append_1([UpGameKeyEventHandlerBase]::LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN68716 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68716, [Exception])) {
                    $e = $jcaughtN68716
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN68716
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


