# Generated Code Do Not Modify
# package org.allbinary.logic.util.event.handler

class BasicEventHandler : JObject {
    static [string] $jinterfaces = ' BasicEventHandlerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $eventStrings = $null
    [object] $eventListenerInterfaceList = $null

    [void] initFields_BasicEventHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.eventStrings = [EventStrings]::getInstance_0()
    }
    [object] jinit_BasicEventHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicEventHandler()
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
            $this.addListenerInterface_1($eventListenerInterface)
        }
    }
    [void] removeListeners_1($vector) {
        $eventListenerInterface = $null
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $eventListenerInterface = $vector.get_1($index)
            $this.removeListener_1($eventListenerInterface)
        }
    }
    [void] addListenerSingleThreaded_1($eventListenerInterface) {
        if ((-not $this.eventListenerInterfaceList.contains_1($eventListenerInterface))) {
            $this.eventListenerInterfaceList.add_1($eventListenerInterface)
        }
    }
    [void] addListenerInterface_1($eventListenerInterface) {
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
    [void] fireEvent_1($eventObject) {
        $eventListenerInterface = $null
        $index = 0
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $this.process_2($eventObject, $eventListenerInterface)
            } catch {
                $jcaughtN69616 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN69616, [Exception])) {
                    $e = $jcaughtN69616
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.eventStrings.FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN69616
                }
            }
            $index++
        }
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $eventListenerInterface.onEvent_1($eventObject)
    }
    [object] getEventListenerInterfaceListP_0() {
        return $this.eventListenerInterfaceList
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.eventStrings.TOTAL_LISTENERS)
        $stringBuffer.appendint_1($this.eventListenerInterfaceList.size_0())
        $eventListenerInterface = $null
        $index = 0
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.get_1($index)
                $stringBuffer.append_1($this.eventStrings.LISTENER_LABEL)
                $stringBuffer.append_1($eventListenerInterface.toString_0())
            } catch {
                $jcaughtN70341 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70341, [Exception])) {
                    $e = $jcaughtN70341
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN70341
                }
            }
            $index++
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


