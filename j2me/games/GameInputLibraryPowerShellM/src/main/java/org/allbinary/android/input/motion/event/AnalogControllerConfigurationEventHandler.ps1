# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.event

class AnalogControllerConfigurationEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $instance = $null

    static AnalogControllerConfigurationEventHandler() {
        [AnalogControllerConfigurationEventHandler]::instance = [AnalogControllerConfigurationEventHandler]::new().jinit_AnalogControllerConfigurationEventHandler_0()
    }

    [void] initFields_AnalogControllerConfigurationEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [AnalogControllerConfigurationEventHandler]::instance
        return $null
    }
    [object] jinit_AnalogControllerConfigurationEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_AnalogControllerConfigurationEventHandler()
        return $this
    }
    [void] addListener_1($analogControllerConfigurationEventListenerInterface) {
        if ((-not $this.list.contains_1($analogControllerConfigurationEventListenerInterface))) {
            $this.list.add_1($analogControllerConfigurationEventListenerInterface)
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
                $playerGameInput.onAnalogControllerConfigurationEvent_1($eventObject)
            } catch {
                $jcaughtN67247 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67247, [Exception])) {
                    $e = $jcaughtN67247
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67247
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $analogControllerConfigurationEventListenerInterface = ($eventListenerInterface)
        $analogControllerConfigurationEventListenerInterface.onAnalogControllerConfigurationEvent_1($eventObject)
    }
}


