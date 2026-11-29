# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatisticsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $storeFrontUsersStatisticsInterface = $null

    [void] initFields_StoreFrontUsersStatisticsView() {
    }
    [object] jinit_StoreFrontUsersStatisticsView_1($storeFrontUsersStatisticsInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontUsersStatisticsView()
        $this.storeFrontUsersStatisticsInterface = $storeFrontUsersStatisticsInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.storeFrontUsersStatisticsInterface.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [StoreFrontUsersStatisticsData]::getInstance_0().NAME, $hashMap)
        return $node
        return $null
    }
}


