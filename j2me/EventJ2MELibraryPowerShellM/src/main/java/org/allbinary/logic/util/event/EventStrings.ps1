# Generated Code Do Not Modify
# package org.allbinary.logic.util.event

class EventStrings : JObject {
    [object] $PERFORMANCE_MESSAGE = $null
    [object] $TOTAL_LISTENERS = $null
    [object] $LISTENER_LABEL = $null
    [object] $FIRE_EVENT = $null
    static [object] $instance = $null

    static EventStrings() {
        [EventStrings]::instance = [EventStrings]::new().jinit_EventStrings_0()
    }

    [void] initFields_EventStrings() {
        $this.PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization'
        $this.TOTAL_LISTENERS = 'Total Listeners: '
        $this.LISTENER_LABEL = ' Listener: '
        $this.FIRE_EVENT = 'fireEvent'
    }

    [object] jinit_EventStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_EventStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [EventStrings]::instance
        return $null
    }
}


