# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics

class RealTimeStoreFrontStatisticsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $storeFrontStatisticsInterface = $null
    [object] $userRole = $null

    [void] initFields_RealTimeStoreFrontStatisticsView() {
    }
    [object] jinit_RealTimeStoreFrontStatisticsView_2($storeFrontStatisticsInterface_l, $userRole_l) {
        $this.jinit_JObject_0()
        $this.initFields_RealTimeStoreFrontStatisticsView()
        $this.storeFrontStatisticsInterface = $storeFrontStatisticsInterface_l
        $this.userRole = $userRole_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([StoreFrontStatisticsData]::getInstance_0().NAME)
        $storeFrontAdvertisementsStatisticsInterface = $this.storeFrontStatisticsInterface.getAdvertisements_0()
        $storeFrontAdvertisementsStatisticsDomNodeInterface = [StoreFrontAdvertisementsStatisticsView]::new().jinit_StoreFrontAdvertisementsStatisticsView_1($storeFrontAdvertisementsStatisticsInterface)
        $node.appendChild_1($storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode_1($document))
        $storeFrontInventoryStatisticsInterface = $this.storeFrontStatisticsInterface.getInventory_0()
        $storeFrontInventoryStatisticsDomNodeInterface = [StoreFrontInventoryStatisticsView]::new().jinit_StoreFrontInventoryStatisticsView_1($storeFrontInventoryStatisticsInterface)
        $node.appendChild_1($storeFrontInventoryStatisticsDomNodeInterface.toXmlNode_1($document))
        $storeFrontOrdersHistoryStatisticsInterface = $this.storeFrontStatisticsInterface.getOrders_0()
        $storeFrontOrdersHistoryStatisticsDomNodeInterface = [StoreFrontOrdersHistoryStatisticsView]::new().jinit_StoreFrontOrdersHistoryStatisticsView_1($storeFrontOrdersHistoryStatisticsInterface)
        $node.appendChild_1($storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode_1($document))
        if (([JR]::eq($this.userRole, [UserRoleFactory]::getInstance_0().ADMINISTRATOR))) {
            $storeFrontUsersStatisticsInterface = $this.storeFrontStatisticsInterface.getUsers_0()
            $storeFrontUsersStatisticsDomNodeInterface = [StoreFrontUsersStatisticsView]::new().jinit_StoreFrontUsersStatisticsView_1($storeFrontUsersStatisticsInterface)
            $node.appendChild_1($storeFrontUsersStatisticsDomNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


