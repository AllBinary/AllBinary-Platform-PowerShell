# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFrontView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $storeFrontInterface = $null

    [void] initFields_StoreFrontView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontView_1($storeFrontInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3(('Constructing: StoreFrontView for: ' + $storeFrontInterface_l.getName_0()), $this, $commonStrings.GET_INSTANCE)
        }
        $this.storeFrontInterface = $storeFrontInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.storeFrontInterface.toHashMap_0()
        $storeFrontData = [StoreFrontData]::getInstance_0()
        $hashMap.put_2($storeFrontData.CURRENTHOMEHOSTNAME, $this.storeFrontInterface.getCurrentHomeHostName_0())
        $hashMap.put_2($storeFrontData.CURRENTHOMEHOSTNAMEPATH, $this.storeFrontInterface.getCurrentHomeHostNamePath_0())
        $hashMap.put_2($storeFrontData.CURRENTHOSTNAME, $this.storeFrontInterface.getCurrentHostName_0())
        $hashMap.put_2($storeFrontData.CURRENTHOSTNAMEPATH, $this.storeFrontInterface.getCurrentHostNamePath_0())
        $hashMap.put_2([BasketData]::NAME, $this.storeFrontInterface.getBasketName_0())
        $node = [ModDomHelper]::createNameValueNodes_3($document, $storeFrontData.NAME, $hashMap)
        return $node
        return $null
    }
}


