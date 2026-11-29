# Generated Code Do Not Modify
# package org.allbinary.debug

class NoDebug : JObject {
    static [string] $jinterfaces = ' DebugInterface '
    static [object] $SINGLETON = $null

    static NoDebug() {
        [NoDebug]::SINGLETON = [NoDebug]::new().jinit_NoDebug_0()
    }

    [void] initFields_NoDebug() {
    }

    [object] jinit_NoDebug_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoDebug()
        return $this
    }
    static [object] getInstance_0() {
        return [NoDebug]::SINGLETON
        return $null
    }
    [void] start_0() {
    }
    [void] stop_0() {
    }
    [object] getMaxTime_0() {
        return 10000L
        return $null
    }
    [object] getStartTime_0() {
        return 0L
        return $null
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
}


