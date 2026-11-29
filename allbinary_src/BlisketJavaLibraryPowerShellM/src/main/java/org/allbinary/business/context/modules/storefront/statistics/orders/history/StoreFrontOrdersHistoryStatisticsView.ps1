# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatisticsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $storeFrontOrdersHistoryStatisticsInterface = $null

    [void] initFields_StoreFrontOrdersHistoryStatisticsView() {
    }
    [object] jinit_StoreFrontOrdersHistoryStatisticsView_1($storeFrontOrdersHistoryStatisticsInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontOrdersHistoryStatisticsView()
        $this.storeFrontOrdersHistoryStatisticsInterface = $storeFrontOrdersHistoryStatisticsInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.storeFrontOrdersHistoryStatisticsInterface.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [StoreFrontOrdersHistoryStatisticsData]::getInstance_0().NAME, $hashMap)
        return $node
        return $null
    }
}


