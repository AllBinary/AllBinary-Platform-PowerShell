# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatisticsData : JObject {
    [object] $NAME = $null
    [object] $NUMBEROFITEMS = $null
    [object] $TOTALVALUE = $null
    static [object] $instance = $null

    static StoreFrontInventoryStatisticsData() {
        [StoreFrontInventoryStatisticsData]::instance = [StoreFrontInventoryStatisticsData]::new().jinit_StoreFrontInventoryStatisticsData_0()
    }

    [void] initFields_StoreFrontInventoryStatisticsData() {
        $this.NAME = 'STOREFRONT_INVENTORY_STATISTICS_NAME'
        $this.NUMBEROFITEMS = 'STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS'
        $this.TOTALVALUE = 'STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE'
    }
    static [object] getInstance_0() {
        return [StoreFrontInventoryStatisticsData]::instance
        return $null
    }
    [object] jinit_StoreFrontInventoryStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontInventoryStatisticsData()
        return $this
    }
}


