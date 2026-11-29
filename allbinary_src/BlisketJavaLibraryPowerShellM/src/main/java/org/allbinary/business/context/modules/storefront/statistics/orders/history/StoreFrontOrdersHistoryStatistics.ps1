# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatistics : JObject {
    static [string] $jinterfaces = ' StoreFrontOrdersHistoryStatisticsInterface '
    [object] $numberOfOrdersLong = $null
    [object] $subTotalMoney = $null
    [object] $shippingCostMoney = $null
    [object] $taxesMoney = $null
    [object] $totalMoney = $null

    [void] initFields_StoreFrontOrdersHistoryStatistics() {
    }
    [object] jinit_StoreFrontOrdersHistoryStatistics_1($storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontOrdersHistoryStatistics()
        $this.subTotalMoney = [Money]::new().jinit_Money_0()
        $this.shippingCostMoney = [Money]::new().jinit_Money_0()
        $this.taxesMoney = [Money]::new().jinit_Money_0()
        $this.totalMoney = [Money]::new().jinit_Money_0()
        $orderHistoryEntityInterface = [OrderHistoryEntityFactory]::getInstance_0()
        $orderHistoryInterfaceVector = $orderHistoryEntityInterface.getStoreOrders_1($storeFrontInterface)
        $numberOfOrders = 0L
        $orderHistoryInterface = $null
        $size = $orderHistoryInterfaceVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $orderHistoryInterface = $orderHistoryInterfaceVector.get_1($index)
            $numberOfOrders = [JR]::i64($numberOfOrders + 1L)
            $this.subTotalMoney.add_1($orderHistoryInterface.getSubTotal_0())
            $this.shippingCostMoney.add_1($orderHistoryInterface.getShippingCost_0())
            $this.taxesMoney.add_1($orderHistoryInterface.getTaxes_0())
            $this.totalMoney.add_1($orderHistoryInterface.getTotal_0())
        }
        $this.numberOfOrdersLong = $numberOfOrders
        return $this
    }
    [object] getNumberOfOrders_0() {
        return $this.numberOfOrdersLong
        return $null
    }
    [object] getSubTotal_0() {
        return $this.subTotalMoney
        return $null
    }
    [object] getShippingCost_0() {
        return $this.shippingCostMoney
        return $null
    }
    [object] getTaxes_0() {
        return $this.taxesMoney
        return $null
    }
    [object] getTotal_0() {
        return $this.totalMoney
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $storeFrontOrdersHistoryStatisticsData = [StoreFrontOrdersHistoryStatisticsData]::getInstance_0()
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, $this.getNumberOfOrders_0().toString_0())
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.SUBTOTAL, $this.getSubTotal_0().toString_0())
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, $this.getShippingCost_0().toString_0())
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.TAXES, $this.getTaxes_0().toString_0())
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.TOTAL, $this.getTotal_0().toString_0())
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


