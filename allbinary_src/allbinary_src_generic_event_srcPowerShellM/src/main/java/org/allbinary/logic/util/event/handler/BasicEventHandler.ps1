# Generated Code Do Not Modify
# package org.allbinary.logic.util.event.handler

class BasicEventHandler : JObject {
    static [string] $jinterfaces = ' BasicEventHandlerInterface '
    [object] $logUtil = $null
    [object] $eventListenerInterfaceList = $null
    static [object] $PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization'

    [void] initFields_BasicEventHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicEventHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicEventHandler()
        $this.eventListenerInterfaceList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $LISTENER = ' Listener: '
        $stringBuffer.append_1('Total Listeners: ')
        $stringBuffer.appendint_1($this.eventListenerInterfaceList.size_0())
        $eventListenerInterface = $null
        $index = 0
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.objectArray[$index]
                $stringBuffer.append_1($LISTENER)
                $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($eventListenerInterface))
            } catch {
                $jcaughtN67441 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67441, [Exception])) {
                    $e = $jcaughtN67441
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.TOSTRING, $e)
                } else {
                    throw $jcaughtN67441
                }
            }
            $index++
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [void] removeAllListeners_0() {
        $this.eventListenerInterfaceList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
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
        $index = 0
        $eventListenerInterface = $null
        while (($index -lt $this.eventListenerInterfaceList.size_0())) {
            try {
                $eventListenerInterface = $this.eventListenerInterfaceList.objectArray[$index]
                $this.process_2($eventObject, $eventListenerInterface)
            } catch {
                $jcaughtN68420 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68420, [Exception])) {
                    $e = $jcaughtN68420
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN68420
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
}


