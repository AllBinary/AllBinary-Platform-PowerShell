# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

class StoreFrontAdvertisementsStatisticsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $storeFrontAdvertisementsStatisticsInterface = $null

    [void] initFields_StoreFrontAdvertisementsStatisticsView() {
    }
    [object] jinit_StoreFrontAdvertisementsStatisticsView_1($storeFrontAdvertisementsStatisticsInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontAdvertisementsStatisticsView()
        $this.storeFrontAdvertisementsStatisticsInterface = $storeFrontAdvertisementsStatisticsInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.storeFrontAdvertisementsStatisticsInterface.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [StoreFrontAdvertisementsStatisticsData]::getInstance_0().NAME, $hashMap)
        return $node
        return $null
    }
}


