# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket

class Basket : JObject {
    static [string] $jinterfaces = ' BasketInterface Serializable '
    [object] $items = $null

    [void] initFields_Basket() {
        $this.items = [StdUtil]::getInstance_0().createHashMap_0()
    }
    [object] jinit_Basket_0() {
        $this.jinit_JObject_0()
        $this.initFields_Basket()
        return $this
    }
    [void] addItem_2($id, $num) {
        if ($this.items.containsKey_1($id)) {
            $oldNumStr = [JString]::newString_1($this.items.get_1($id))
            $oldNumInt = [JInteger]::valueOf_1($oldNumStr)
            $numInt = [JInteger]::valueOf_1($num)
            $newNumInt = [JR]::i32($oldNumInt.intValue_0() + $numInt.intValue_0())
            $this.items.put_2($id, $newNumInt.toString_0())
        } else {
            $this.items.put_2($id, $num)
        }
    }
    [void] removeItem_1($id) {
        $this.items.remove_1($id)
    }
    [void] adjustItem_2($id, $num) {
        if (([JInteger]::valueOf_1($num).intValue_0() -gt 0)) {
            $this.items.put_2($id, $num)
        } else {
            $this.items.remove_1($id)
        }
    }
    [object] getTotalWeight_0() {
        $itemsAndNumberInBasket = $this.getItems_0()
        $totalWeight = [Money]::new().jinit_Money_0()
        if (($itemsAndNumberInBasket.size_0() -gt 0)) {
            $items_l = $itemsAndNumberInBasket.keySet_0()
            $product = $null
            $weightFloat = $null
            $itemArray = $items_l.toArray_0()
            $size = $itemArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $product = [JString]::newString_1($itemArray[$index])
                $weightFloat = [JR]::f32([InventoryEntity]::new().jinit_InventoryEntity_0().getWeight_1($product))
                $weightFloat = [JR]::f32([JR]::f32($this.getNumberOf_1($product).floatValue_0() * $weightFloat.floatValue_0()))
                $totalWeight.add_1($weightFloat.toString_0())
            }
        }
        return $totalWeight.toString_0()
        return $null
    }
    [object] getNumberOfItems_0() {
        return $this.items.size_0()
        return $null
    }
    [object] getIds_0() {
        $set = $this.items.keySet_0()
        return $set
        return $null
    }
    [object] getItems_0() {
        return $this.items
        return $null
    }
    [object] getNumberOf_1($product) {
        $numStr = $this.items.get_1($product)
        return [JInteger]::valueOf_1($numStr)
        return $null
    }
    [object] getSubTotal_0() {
        $itemsAndNumberInBasket = $this.getItems_0()
        $subTotal = [Money]::new().jinit_Money_0()
        if (($itemsAndNumberInBasket.size_0() -gt 0)) {
            $items_l = $itemsAndNumberInBasket.keySet_0()
            $inventoryEntityFactory = [InventoryEntityFactory]::getInstance_0()
            $inventoryEntity = $inventoryEntityFactory.getInventoryEntityInstance_0()
            $itemArray = $items_l.toArray_0()
            $size = $itemArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $product = [JString]::newString_1($itemArray[$index])
                $itemInterface = $inventoryEntity.getItem_1($product)
                $productTotal = $itemInterface.getPrice_0()
                $productTotal.multiply_1($this.getNumberOf_1($product).intValue_0())
                $subTotal.add_1($productTotal.toString_0())
            }
        }
        return $subTotal
        return $null
    }
}


