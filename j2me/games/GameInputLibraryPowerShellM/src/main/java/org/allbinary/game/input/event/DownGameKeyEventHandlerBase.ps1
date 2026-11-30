# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class DownGameKeyEventHandlerBase : BasicEventHandler {
    [object] $list = $null
    static [object] $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: '
    static [object] $LISTENER_LABEL = ' PlayerGameInput Listener: '

    [void] initFields_DownGameKeyEventHandlerBase() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_DownGameKeyEventHandlerBase_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_DownGameKeyEventHandlerBase()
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
                $playerGameInput.onDownGameKeyEvent_1($eventObject)
            } catch {
                $jcaughtN67815 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67815, [Exception])) {
                    $e = $jcaughtN67815
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67815
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $downGameKeyEventListenerInterface = $eventListenerInterface
        $downGameKeyEventListenerInterface.onDownGameKeyEvent_1($eventObject)
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicEventHandler]$this).toString_0())
        $stringBuffer.append_1([DownGameKeyEventHandlerBase]::TOTAL_LISTENERS)
        $stringBuffer.appendint_1($this.list.size_0())
        $eventListenerInterface = $null
        $size = $this.list.size_0()
        $index = 0
        while (($index -lt $size)) {
            try {
                $eventListenerInterface = $this.list.get_1($index)
                $stringBuffer.append_1([DownGameKeyEventHandlerBase]::LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN68754 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68754, [Exception])) {
                    $e = $jcaughtN68754
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN68754
                }
            }
            $index++
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


