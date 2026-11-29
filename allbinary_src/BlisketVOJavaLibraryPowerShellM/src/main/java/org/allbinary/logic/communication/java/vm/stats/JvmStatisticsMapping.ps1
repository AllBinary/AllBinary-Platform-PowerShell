# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsMapping : JvmStatistics {
    static [string] $jinterfaces = ' TableMappingInterface '

    [void] initFields_JvmStatisticsMapping() {
    }
    [object] jinit_JvmStatisticsMapping_0() {
        $this.jinit_JvmStatistics_0()
        $this.initFields_JvmStatisticsMapping()
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([JvmStatisticsData]::FREE_MEMORY_BYTES, $this.getFreeMemoryBytesString_0())
        $hashMap.put_2([JvmStatisticsData]::FREE_MEMORY_KILOBYTES, $this.getFreeMemoryKilobytesString_0())
        $hashMap.put_2([JvmStatisticsData]::FREE_MEMORY_MEGABYTES, $this.getFreeMemoryMegabytesString_0())
        $hashMap.put_2([JvmStatisticsData]::MAX_MEMORY_BYTES, $this.getMaxMemoryBytesString_0())
        $hashMap.put_2([JvmStatisticsData]::MAX_MEMORY_KILOBYTES, $this.getMaxMemoryKilobytesString_0())
        $hashMap.put_2([JvmStatisticsData]::MAX_MEMORY_MEGABYTES, $this.getMaxMemoryMegabytesString_0())
        $hashMap.put_2([JvmStatisticsData]::NUMBER_OF_THREADS, $this.getNumberOfThreadsString_0())
        $hashMap.put_2([JvmStatisticsData]::TOTAL_MEMORY_BYTES, $this.getTotalMemoryBytesString_0())
        $hashMap.put_2([JvmStatisticsData]::TOTAL_MEMORY_KILOBYTES, $this.getTotalMemoryKilobytesString_0())
        $hashMap.put_2([JvmStatisticsData]::TOTAL_MEMORY_MEGABYTES, $this.getTotalMemoryMegabytesString_0())
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [JvmStatisticsData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.getFreeMemoryBytesString_0())
        $vector.add_1($this.getFreeMemoryKilobytesString_0())
        $vector.add_1($this.getFreeMemoryMegabytesString_0())
        $vector.add_1($this.getMaxMemoryBytesString_0())
        $vector.add_1($this.getMaxMemoryKilobytesString_0())
        $vector.add_1($this.getMaxMemoryMegabytesString_0())
        $vector.add_1($this.getNumberOfThreadsString_0())
        $vector.add_1($this.getTotalMemoryBytesString_0())
        $vector.add_1($this.getTotalMemoryKilobytesString_0())
        $vector.add_1($this.getTotalMemoryMegabytesString_0())
        return $vector
        return $null
    }
}


