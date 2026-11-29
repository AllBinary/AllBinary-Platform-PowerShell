# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics

class RealTimeStoreFrontStatistics : JObject {
    static [string] $jinterfaces = ' StoreFrontStatisticsInterface '
    [object] $storeFrontAdvertisementsStatisticsInterface = $null
    [object] $storeFrontUsersStatisticsInterface = $null
    [object] $storeFrontInventoryStatisticsInterface = $null
    [object] $storeFrontOrderHistoryStatisticsInterface = $null

    [void] initFields_RealTimeStoreFrontStatistics() {
    }
    [object] jinit_RealTimeStoreFrontStatistics_1($storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_RealTimeStoreFrontStatistics()
        $this.storeFrontAdvertisementsStatisticsInterface = [StoreFrontAdvertisementsStatistics]::new().jinit_StoreFrontAdvertisementsStatistics_1($storeFrontInterface)
        $this.storeFrontUsersStatisticsInterface = [StoreFrontUsersStatistics]::new().jinit_StoreFrontUsersStatistics_1($storeFrontInterface)
        $this.storeFrontInventoryStatisticsInterface = [StoreFrontInventoryStatistics]::new().jinit_StoreFrontInventoryStatistics_1($storeFrontInterface)
        $this.storeFrontOrderHistoryStatisticsInterface = [StoreFrontOrdersHistoryStatistics]::new().jinit_StoreFrontOrdersHistoryStatistics_1($storeFrontInterface)
        return $this
    }
    [object] getAdvertisements_0() {
        return $this.storeFrontAdvertisementsStatisticsInterface
        return $null
    }
    [object] getUsers_0() {
        return $this.storeFrontUsersStatisticsInterface
        return $null
    }
    [object] getInventory_0() {
        return $this.storeFrontInventoryStatisticsInterface
        return $null
    }
    [object] getOrders_0() {
        return $this.storeFrontOrderHistoryStatisticsInterface
        return $null
    }
}


