# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class BasicItemView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $basicItemData = $null
    [object] $itemInterface = $null
    [object] $vector = $null

    [void] initFields_BasicItemView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_BasicItemView_2($itemInterface_l, $vector_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicItemView()
        $this.itemInterface = $itemInterface_l
        $this.vector = $vector_l
        return $this
    }
    [object] toXmlNode_1($document) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'toXmlNode')
        }
        $hashMap = $this.itemInterface.toHashMap_0()
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $hashMap.put_2($this.basicItemData.IMAGE, $EMPTY_STRING)
        $stringUtil = [StringUtil]::getInstance_0()
        $keySet = $hashMap.keySet_0()
        $node = $document.createElement_1($this.basicItemData.ITEM)
        $nameArray = $keySet.toArray_0()
        $size2 = $nameArray.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $name = $nameArray[$index]
            $value = $hashMap.get_1($name)
            $value = $stringUtil.getNonNull_1($value)
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
        }
        $totalNode = [ModDomHelper]::createNameValueNodes_3($document, $this.basicItemData.TOTAL, $this.itemInterface.getTotal_0().toString_0())
        $node.appendChild_1($totalNode)
        $size = $this.vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $domNodeInterface = $this.vector.get_1($index)
            $customNode = $domNodeInterface.toXmlNode_1($document)
            $node.appendChild_1($customNode)
        }
        return $node
        return $null
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
}


