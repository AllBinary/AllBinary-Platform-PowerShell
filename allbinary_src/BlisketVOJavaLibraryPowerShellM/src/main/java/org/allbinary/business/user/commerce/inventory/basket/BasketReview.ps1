# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket

class BasketReview : JObject {
    [object] $items = $null

    [void] initFields_BasketReview() {
        $this.items = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_BasketReview_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasketReview()
        return $this
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [void] addItem_1($item) {
        $this.items.add_1($item)
    }
    [object] getItems_0() {
        return $this.items
        return $null
    }
    [void] removeItem_1($id) {
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            if (($item.getId_0().compareTo_1($id) -eq 0)) {
                $this.items.remove_1($item)
            }
        }
    }
    [void] adjustItem_2($id, $num) {
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            if (($item.getId_0().compareTo_1($id) -eq 0)) {
                $item.setNumber_1($num)
            }
        }
    }
    [object] getTotalWeight_0() {
        $weightFloat = 0.0
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            $weightFloat = [JR]::f32($weightFloat + [JR]::f32($item.getWeight_0()).floatValue_0())
        }
        return [JR]::f32($weightFloat).toString_0()
        return $null
    }
    [object] getNumberOfItems_0() {
        return $this.items.size_0()
        return $null
    }
    [object] getIds_0() {
        $idSet = [HashSet]::new().jinit_HashSet_0()
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            $idSet.add_1($item.getId_0())
        }
        return $idSet
        return $null
    }
    [object] getNumberOf_1($id) {
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            if (($item.getId_0().compareTo_1($id) -eq 0)) {
                return $item.getNumber_0()
            }
        }
        return 0
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([BasketData]::BASKET)
        $itemArray = $this.items.toArray_0()
        $size = $itemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $itemArray[$index]
            $node.appendChild_1([ItemView]::new().jinit_ItemView_2($item, [BasicArrayListD]::new().jinit_BasicArrayListD_0()).toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


