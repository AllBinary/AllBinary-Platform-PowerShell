# Generated Code Do Not Modify
# package org.allbinary.debug

class AndroidDebug : JObject {
    static [string] $jinterfaces = ' DebugInterface '
    [object] $startTime = 0L
    [object] $running = $false
    [object] $bufferSize = 0

    [void] initFields_AndroidDebug() {
        $this.startTime = [JLong]::MAX_VALUE
        $this.running = $false
        $this.bufferSize = [JR]::imul([JR]::imul(32, 1024), 1024)
    }

    [object] jinit_AndroidDebug_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidDebug()
        return $this
    }
    [void] start_0() {
        $this.setStartTime_1([JSystem]::currentTimeMillis_0())
        [Debug]::startMethodTracing_2('trace', $this.bufferSize)
        $this.setRunning_1($true)
    }
    [void] stop_0() {
        $this.startTime = [JLong]::MAX_VALUE
        [Debug]::stopMethodTracing_0()
        $this.setRunning_1($false)
    }
    [object] getMaxTime_0() {
        return 120000L
        return $null
    }
    [void] setStartTime_1($startTime_l) {
        $this.startTime = $startTime_l
    }
    [object] getStartTime_0() {
        return $this.startTime
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
}


