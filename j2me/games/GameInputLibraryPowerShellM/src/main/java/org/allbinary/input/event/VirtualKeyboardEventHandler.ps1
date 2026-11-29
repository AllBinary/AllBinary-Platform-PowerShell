# Generated Code Do Not Modify
# package org.allbinary.input.event

class VirtualKeyboardEventHandler : BasicEventHandler {
    [object] $SHOW_EVENT = $null
    [object] $HIDE_EVENT = $null
    static [object] $gameKeyEventHandler = $null

    static VirtualKeyboardEventHandler() {
        [VirtualKeyboardEventHandler]::gameKeyEventHandler = [VirtualKeyboardEventHandler]::new().jinit_VirtualKeyboardEventHandler_0()
    }

    [void] initFields_VirtualKeyboardEventHandler() {
        $this.SHOW_EVENT = [VirtualKeyboardEvent]::new().jinit_VirtualKeyboardEvent_1([BooleanFactory]::getInstance_0().TRUE)
        $this.HIDE_EVENT = [VirtualKeyboardEvent]::new().jinit_VirtualKeyboardEvent_1([BooleanFactory]::getInstance_0().FALSE)
    }
    [object] jinit_VirtualKeyboardEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_VirtualKeyboardEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [VirtualKeyboardEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $virtualKeyboardEventListenerInterface = $eventListenerInterface
        $virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent_1($eventObject)
    }
    [void] open_0() {
        try {
            [Thread]::sleep_1(120)
            $this.fireEvent_1($this.SHOW_EVENT)
        } catch {
            $jcaughtN69196 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69196, [Exception])) {
                $e = $jcaughtN69196
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'open', $e)
            } else {
                throw $jcaughtN69196
            }
        }
    }
    [void] close_0() {
        try {
            [Thread]::sleep_1(120)
            $this.fireEvent_1($this.HIDE_EVENT)
        } catch {
            $jcaughtN69379 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69379, [Exception])) {
                $e = $jcaughtN69379
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CLOSE, $e)
            } else {
                throw $jcaughtN69379
            }
        }
    }
}


