# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsData : JObject {
    static [object] $JVM_STATISTICS = 'JVM_STATISTICS_'
    static [object] $NAME = $null
    static [object] $TOTAL_MEMORY_BYTES = $null
    static [object] $TOTAL_MEMORY_KILOBYTES = $null
    static [object] $TOTAL_MEMORY_MEGABYTES = $null
    static [object] $FREE_MEMORY_BYTES = $null
    static [object] $FREE_MEMORY_KILOBYTES = $null
    static [object] $FREE_MEMORY_MEGABYTES = $null
    static [object] $MAX_MEMORY_BYTES = $null
    static [object] $MAX_MEMORY_KILOBYTES = $null
    static [object] $MAX_MEMORY_MEGABYTES = $null
    static [object] $NUMBER_OF_THREADS = $null

    static JvmStatisticsData() {
        [JvmStatisticsData]::NAME = ([JvmStatisticsData]::JVM_STATISTICS + 'NAME')
        [JvmStatisticsData]::TOTAL_MEMORY_BYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'TOTAL_MEMORY_BYTES')
        [JvmStatisticsData]::TOTAL_MEMORY_KILOBYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'TOTAL_MEMORY_KILOBYTES')
        [JvmStatisticsData]::TOTAL_MEMORY_MEGABYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'TOTAL_MEMORY_MEGABYTES')
        [JvmStatisticsData]::FREE_MEMORY_BYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'FREE_MEMORY_BYTES')
        [JvmStatisticsData]::FREE_MEMORY_KILOBYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'FREE_MEMORY_KILOBYTES')
        [JvmStatisticsData]::FREE_MEMORY_MEGABYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'FREE_MEMORY_MEGABYTES')
        [JvmStatisticsData]::MAX_MEMORY_BYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'MAX_MEMORY_BYTES')
        [JvmStatisticsData]::MAX_MEMORY_KILOBYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'MAX_MEMORY_KILOBYTES')
        [JvmStatisticsData]::MAX_MEMORY_MEGABYTES = ([JvmStatisticsData]::JVM_STATISTICS + 'MAX_MEMORY_MEGABYTES')
        [JvmStatisticsData]::NUMBER_OF_THREADS = ([JvmStatisticsData]::JVM_STATISTICS + 'NUMBER_OF_THREADS')
    }

    [void] initFields_JvmStatisticsData() {
    }
    [object] jinit_JvmStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_JvmStatisticsData()
        return $this
    }
}


