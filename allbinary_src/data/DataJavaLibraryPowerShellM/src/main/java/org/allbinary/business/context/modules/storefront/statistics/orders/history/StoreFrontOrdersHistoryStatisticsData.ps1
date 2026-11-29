# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatisticsData : JObject {
    [object] $NAME = $null
    [object] $NUMBEROFORDERS = $null
    [object] $SUBTOTAL = $null
    [object] $SHIPPINGCOST = $null
    [object] $TAXES = $null
    [object] $TOTAL = $null
    static [object] $instance = $null

    static StoreFrontOrdersHistoryStatisticsData() {
        [StoreFrontOrdersHistoryStatisticsData]::instance = [StoreFrontOrdersHistoryStatisticsData]::new().jinit_StoreFrontOrdersHistoryStatisticsData_0()
    }

    [void] initFields_StoreFrontOrdersHistoryStatisticsData() {
        $this.NAME = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME'
        $this.NUMBEROFORDERS = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS'
        $this.SUBTOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL'
        $this.SHIPPINGCOST = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST'
        $this.TAXES = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES'
        $this.TOTAL = 'STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL'
    }
    static [object] getInstance_0() {
        return [StoreFrontOrdersHistoryStatisticsData]::instance
        return $null
    }
    [object] jinit_StoreFrontOrdersHistoryStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontOrdersHistoryStatisticsData()
        return $this
    }
}


