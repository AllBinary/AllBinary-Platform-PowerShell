# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class ItemView : JObject {
    [object] $itemInterface = $null
    [object] $vector = $null

    [void] initFields_ItemView() {
    }
    [object] jinit_ItemView_2($itemInterface_l, $vector_l) {
        $this.jinit_JObject_0()
        $this.initFields_ItemView()
        $this.itemInterface = $itemInterface_l
        $this.vector = $vector_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.itemInterface.toHashMap_0()
        $keySet = $hashMap.keySet_0()
        $node = $document.createElement_1([ItemData]::ITEM)
        $basicItemView = [BasicItemView]::new().jinit_BasicItemView_2($this.itemInterface, $this.vector)
        $node.appendChild_1($basicItemView.toXmlNode_1($document))
        $stringUtil = [StringUtil]::getInstance_0()
        $nameArray = $keySet.toArray_0()
        $size = $nameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $name = $nameArray[$index]
            $value = $hashMap.get_1($name)
            $value = $stringUtil.getNonNull_1($value)
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
        }
        $shippingAddressNode = $document.createElement_1([StreetAddressData]::NAME)
        $shippingAddressNode.appendChild_1($this.itemInterface.getShippingAddress_0().toXmlNode_1($document))
        return $node
        return $null
    }
}


