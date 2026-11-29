# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatistics : JObject {
    static [string] $jinterfaces = ' StoreFrontInventoryStatisticsInterface '
    [object] $totalNumberOfItems = 0L
    [object] $totalInventorySaleValueMoney = $null

    [void] initFields_StoreFrontInventoryStatistics() {
    }
    [object] jinit_StoreFrontInventoryStatistics_1($storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontInventoryStatistics()
        $this.totalInventorySaleValueMoney = [Money]::new().jinit_Money_0()
        $inventoryEntityInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
        $itemVector = $inventoryEntityInterface.getItems_1($storeFrontInterface)
        $size = $itemVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $itemInterface = $itemVector.get_1($index)
            $numberInStock = [JInteger]::valueOf_1($itemInterface.getNumber_0()).intValue_0()
            $this.totalNumberOfItems = [JR]::i64($this.totalNumberOfItems + [long]($numberInStock))
            $itemPriceMoney = $itemInterface.getPrice_0()
            $itemPriceMoney.multiply_1($numberInStock)
            $this.totalInventorySaleValueMoney.add_1($itemPriceMoney.toString_0())
        }
        return $this
    }
    [object] getNumber_0() {
        return $this.totalNumberOfItems
        return $null
    }
    [object] getTotal_0() {
        return $this.totalInventorySaleValueMoney
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([StoreFrontInventoryStatisticsData]::getInstance_0().NUMBEROFITEMS, $this.getNumber_0().toString_0())
        $hashMap.put_2([StoreFrontInventoryStatisticsData]::getInstance_0().TOTALVALUE, $this.getTotal_0().toString_0())
        return $hashMap
        return $null
    }
    [object] toVector_0() {
        return $null
        return $null
    }
    [object] getKey_0() {
        return $null
        return $null
    }
}


