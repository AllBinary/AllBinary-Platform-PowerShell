# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatisticsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $storeFrontInventoryStatisticsInterface = $null

    [void] initFields_StoreFrontInventoryStatisticsView() {
    }
    [object] jinit_StoreFrontInventoryStatisticsView_1($storeFrontInventoryStatisticsInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontInventoryStatisticsView()
        $this.storeFrontInventoryStatisticsInterface = $storeFrontInventoryStatisticsInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.storeFrontInventoryStatisticsInterface.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [StoreFrontInventoryStatisticsData]::getInstance_0().NAME, $hashMap)
        return $node
        return $null
    }
}


