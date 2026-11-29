# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats

class JvmStatistics : JObject {
    [object] $runtime = $null

    [void] initFields_JvmStatistics() {
    }
    [object] jinit_JvmStatistics_0() {
        $this.jinit_JObject_0()
        $this.initFields_JvmStatistics()
        $this.runtime = [Runtime]::getRuntime_0()
        return $this
    }
    [object] getFreeMemoryBytes_0() {
        return $this.runtime.freeMemory_0()
        return $null
    }
    [object] getFreeMemoryKilobytes_0() {
        return [JR]::ldiv($this.getFreeMemoryBytes_0(), 1024L)
        return $null
    }
    [object] getFreeMemoryMegabytes_0() {
        return [JR]::ldiv($this.getFreeMemoryKilobytes_0(), 1024L)
        return $null
    }
    [object] getMaxMemoryBytes_0() {
        return $this.runtime.maxMemory_0()
        return $null
    }
    [object] getMaxMemoryKilobytes_0() {
        return [JR]::ldiv($this.getMaxMemoryBytes_0(), 1024L)
        return $null
    }
    [object] getMaxMemoryMegabytes_0() {
        return [JR]::ldiv($this.getMaxMemoryKilobytes_0(), 1024L)
        return $null
    }
    [object] getTotalMemoryBytes_0() {
        return $this.runtime.totalMemory_0()
        return $null
    }
    [object] getTotalMemoryKilobytes_0() {
        return [JR]::ldiv($this.getTotalMemoryBytes_0(), 1024L)
        return $null
    }
    [object] getTotalMemoryMegabytes_0() {
        return [JR]::ldiv($this.getTotalMemoryKilobytes_0(), 1024L)
        return $null
    }
    [object] getFreeMemoryBytesLong_0() {
        return $this.getFreeMemoryBytes_0()
        return $null
    }
    [object] getFreeMemoryKilobytesLong_0() {
        return $this.getFreeMemoryKilobytes_0()
        return $null
    }
    [object] getFreeMemoryMegabytesLong_0() {
        return $this.getFreeMemoryMegabytes_0()
        return $null
    }
    [object] getMaxMemoryBytesLong_0() {
        return $this.getMaxMemoryBytes_0()
        return $null
    }
    [object] getMaxMemoryKilobytesLong_0() {
        return $this.getMaxMemoryKilobytes_0()
        return $null
    }
    [object] getMaxMemoryMegabytesLong_0() {
        return $this.getMaxMemoryMegabytes_0()
        return $null
    }
    [object] getTotalMemoryBytesLong_0() {
        return $this.getTotalMemoryBytes_0()
        return $null
    }
    [object] getTotalMemoryKilobytesLong_0() {
        return $this.getTotalMemoryKilobytes_0()
        return $null
    }
    [object] getTotalMemoryMegabytesLong_0() {
        return $this.getTotalMemoryMegabytes_0()
        return $null
    }
    [object] getFreeMemoryBytesString_0() {
        return $this.getFreeMemoryBytesLong_0().toString_0()
        return $null
    }
    [object] getFreeMemoryKilobytesString_0() {
        return $this.getFreeMemoryKilobytesLong_0().toString_0()
        return $null
    }
    [object] getFreeMemoryMegabytesString_0() {
        return $this.getFreeMemoryMegabytesLong_0().toString_0()
        return $null
    }
    [object] getMaxMemoryBytesString_0() {
        return $this.getMaxMemoryBytesLong_0().toString_0()
        return $null
    }
    [object] getMaxMemoryKilobytesString_0() {
        return $this.getMaxMemoryKilobytesLong_0().toString_0()
        return $null
    }
    [object] getMaxMemoryMegabytesString_0() {
        return $this.getMaxMemoryMegabytesLong_0().toString_0()
        return $null
    }
    [object] getTotalMemoryBytesString_0() {
        return $this.getTotalMemoryBytesLong_0().toString_0()
        return $null
    }
    [object] getTotalMemoryKilobytesString_0() {
        return $this.getTotalMemoryKilobytesLong_0().toString_0()
        return $null
    }
    [object] getTotalMemoryMegabytesString_0() {
        return $this.getTotalMemoryMegabytesLong_0().toString_0()
        return $null
    }
    [object] getNumberOfThreads_0() {
        return [long]([Thread]::activeCount_0())
        return $null
    }
    [object] getNumberOfThreadsLong_0() {
        return $this.getNumberOfThreads_0()
        return $null
    }
    [object] getNumberOfThreadsString_0() {
        return $this.getNumberOfThreadsLong_0().toString_0()
        return $null
    }
    [void] collectGarbage_0() {
        $this.runtime.gc_0()
    }
}


