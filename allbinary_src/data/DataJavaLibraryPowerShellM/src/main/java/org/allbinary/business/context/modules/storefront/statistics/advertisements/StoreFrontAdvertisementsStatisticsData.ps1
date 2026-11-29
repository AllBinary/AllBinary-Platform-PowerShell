# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

class StoreFrontAdvertisementsStatisticsData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static StoreFrontAdvertisementsStatisticsData() {
        [StoreFrontAdvertisementsStatisticsData]::instance = [StoreFrontAdvertisementsStatisticsData]::new().jinit_StoreFrontAdvertisementsStatisticsData_0()
    }

    [void] initFields_StoreFrontAdvertisementsStatisticsData() {
        $this.NAME = 'STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME'
    }
    static [object] getInstance_0() {
        return [StoreFrontAdvertisementsStatisticsData]::instance
        return $null
    }
    [object] jinit_StoreFrontAdvertisementsStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontAdvertisementsStatisticsData()
        return $this
    }
}


