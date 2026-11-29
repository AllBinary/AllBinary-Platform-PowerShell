# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics

class StoreFrontStatisticsData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static StoreFrontStatisticsData() {
        [StoreFrontStatisticsData]::instance = [StoreFrontStatisticsData]::new().jinit_StoreFrontStatisticsData_0()
    }

    [void] initFields_StoreFrontStatisticsData() {
        $this.NAME = 'STOREFRONT_STATISTICS_NAME'
    }
    static [object] getInstance_0() {
        return [StoreFrontStatisticsData]::instance
        return $null
    }
    [object] jinit_StoreFrontStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontStatisticsData()
        return $this
    }
}


