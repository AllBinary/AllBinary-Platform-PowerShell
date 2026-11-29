# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders

class StoreFrontOrdersStatisticsData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static StoreFrontOrdersStatisticsData() {
        [StoreFrontOrdersStatisticsData]::instance = [StoreFrontOrdersStatisticsData]::new().jinit_StoreFrontOrdersStatisticsData_0()
    }

    [void] initFields_StoreFrontOrdersStatisticsData() {
        $this.NAME = 'STOREFRONT_ORDERS_STATISTICS_NAME'
    }
    static [object] getInstance_0() {
        return [StoreFrontOrdersStatisticsData]::instance
        return $null
    }
    [object] jinit_StoreFrontOrdersStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontOrdersStatisticsData()
        return $this
    }
}


