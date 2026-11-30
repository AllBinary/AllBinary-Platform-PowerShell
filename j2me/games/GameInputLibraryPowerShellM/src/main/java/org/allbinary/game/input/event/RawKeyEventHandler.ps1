# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class RawKeyEventHandler : JObject {
    [object] $logUtil = $null
    [object] $eventListenerInterfaceList = $null
    static [object] $instance = $null
    static [object] $TOTAL_LISTENERS = 'Total Listeners: '
    static [object] $LISTENER_LABEL = ' Listener: '

    static RawKeyEventHandler() {
        [RawKeyEventHandler]::instance = [RawKeyEventHandler]::new().jinit_RawKeyEventHandler_0()
    }

    [void] initFields_RawKeyEventHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [RawKeyEventHandler]::instance
        return $null
    }
    [object] jinit_RawKeyEventHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_RawKeyEventHandler()
        $this.eventListenerInterfaceList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] removeAllListeners_0() {
        $this.eventListenerInterfaceList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [void] addListeners_1($vector) {
        $eventListenerInterface = $null
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $eventListenerInterface = $vector.get_1($index)
            $this.addListener_1($eventListenerInterface)
        }
    }
    [void] addListenerSingleThreaded_1($eventListenerInterface) {
        if ((-not $this.eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $this.eventListenerInterfaceList.add_1($eventListenerInterface)
        }
    }
    [void] addListener_1($eventListenerInterface) {
        if ((-not $this.eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $this.eventListenerInterfaceList.add_1($eventListenerInterface)
        }
    }
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        $this.eventListenerInterfaceList.remove_1($eventListenerInterface)
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.eventListenerInterfaceList.remove_1($eventListenerInterface)
    }
    [void] fireEvent_3($keyCode, $deviceId, $repeated) {
        $eventListenerInterface = $null
        $index = 0
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $this.process_4($keyCode, $deviceId, $repeated, $eventListenerInterface)
            } catch {
                $jcaughtN67877 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67877, [Exception])) {
                    $e = $jcaughtN67877
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67877
                }
            }
            $index++
        }
    }
    [void] process_4($keyCode, $deviceId, $repeated, $eventListenerInterface) {
        $eventListenerInterface.onEventRaw_3($keyCode, $deviceId, $repeated)
    }
    [object] getEventListenerInterfaceListP_0() {
        return $this.eventListenerInterfaceList
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([RawKeyEventHandler]::TOTAL_LISTENERS)
        $stringBuffer.appendint_1($this.eventListenerInterfaceList.size_0())
        $eventListenerInterface = $null
        $index = 0
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $stringBuffer.append_1([RawKeyEventHandler]::LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN68794 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68794, [Exception])) {
                    $e = $jcaughtN68794
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN68794
                }
            }
            $index++
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


