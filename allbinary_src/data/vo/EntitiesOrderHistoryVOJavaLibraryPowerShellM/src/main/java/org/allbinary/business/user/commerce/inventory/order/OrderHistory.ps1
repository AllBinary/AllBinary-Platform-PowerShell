# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order

class OrderHistory : Order {
    static [string] $jinterfaces = ' OrderHistoryInterface '
    [object] $userName = $null
    [object] $shippingAddress = $null
    [object] $billingAddress = $null
    [object] $payment = $null
    [object] $shipDate = $null
    [object] $orderDate = $null
    [object] $transDate = $null
    [object] $cancelDate = $null
    [object] $status = $null
    [object] $subTotal = $null
    [object] $shippingCost = $null
    [object] $taxes = $null
    [object] $total = $null

    [void] initFields_OrderHistory() {
    }
    [object] jinit_OrderHistory_1($basketInterface) {
        $this.jinit_Order_1($basketInterface)
        $this.initFields_OrderHistory()
        return $this
    }
    [object] jinit_OrderHistory_2([object]$basketInterface, [OrderHistory]$orderHistory) {
        $this.jinit_Order_6($orderHistory.getStoreName_0(), $basketInterface, $orderHistory.getId_0(), $orderHistory.getShippingMethod_0(), $orderHistory.getSpecial_0(), $orderHistory.getPaymentMethod_0())
        $this.initFields_OrderHistory()
        $this.userName = $orderHistory.getUserName_0()
        $this.shippingAddress = $orderHistory.getShippingAddress_0()
        $this.billingAddress = $orderHistory.getBillingAddress_0()
        $this.payment = $orderHistory.getPaymentInfo_0()
        $this.shipDate = $orderHistory.getShipDate_0()
        $this.orderDate = $orderHistory.getOrderDate_0()
        $this.transDate = $orderHistory.getTransDate_0()
        $this.cancelDate = $orderHistory.getCancelDate_0()
        $this.status = $orderHistory.getStatus_0()
        $this.subTotal = $orderHistory.getSubTotal_0()
        $this.shippingCost = $orderHistory.getShippingCost_0()
        $this.taxes = $orderHistory.getTaxes_0()
        $this.total = $orderHistory.getTotal_0()
        ([Order]$this).setUserComments_1($orderHistory.getUserComments_0())
        ([Order]$this).setUserCancelComments_1($orderHistory.getUserCancelComments_0())
        ([Order]$this).setStoreComments_1($orderHistory.getStoreComments_0())
        ([Order]$this).setStoreCancelComments_1($orderHistory.getStoreCancelComments_0())
        return $this
    }
    [object] jinit_OrderHistory_2([object]$basketInterface, [object]$orderHistoryHashMap) {
        $this.jinit_Order_6($orderHistoryHashMap.get_1([StoreFrontData]::getInstance_0().NAME), $basketInterface, $orderHistoryHashMap.get_1([OrderData]::ID), $orderHistoryHashMap.get_1([ShippingMethodData]::NAME), $orderHistoryHashMap.get_1([EntryData]::getInstance_0().SPECIAL), $orderHistoryHashMap.get_1([PaymentData]::METHOD))
        $this.initFields_OrderHistory()
        $this.shippingAddress = [StreetAddress]::new().jinit_StreetAddress_6($orderHistoryHashMap.get_1([ShippingAddressData]::NAME), $orderHistoryHashMap.get_1([ShippingAddressData]::STREET), $orderHistoryHashMap.get_1([ShippingAddressData]::CITY), $orderHistoryHashMap.get_1([ShippingAddressData]::STATE), $orderHistoryHashMap.get_1([ShippingAddressData]::CODE), $orderHistoryHashMap.get_1([ShippingAddressData]::COUNTRY))
        $this.billingAddress = [StreetAddress]::new().jinit_StreetAddress_6($orderHistoryHashMap.get_1([BillingAddressData]::NAME), $orderHistoryHashMap.get_1([BillingAddressData]::STREET), $orderHistoryHashMap.get_1([BillingAddressData]::CITY), $orderHistoryHashMap.get_1([BillingAddressData]::STATE), $orderHistoryHashMap.get_1([BillingAddressData]::CODE), $orderHistoryHashMap.get_1([BillingAddressData]::COUNTRY))
        $this.payment = [Payment]::new().jinit_Payment_1($orderHistoryHashMap)
        $this.userName = $orderHistoryHashMap.get_1([UserData]::USERNAME)
        $this.orderDate = $orderHistoryHashMap.get_1([OrderHistoryData]::ORDERDATE)
        $this.shipDate = $orderHistoryHashMap.get_1([OrderHistoryData]::SHIPPEDDATE)
        $this.transDate = $orderHistoryHashMap.get_1([OrderHistoryData]::TRANSDATE)
        $this.cancelDate = $orderHistoryHashMap.get_1([OrderHistoryData]::CANCELDATE)
        $this.status = $orderHistoryHashMap.get_1([OrderHistoryData]::STATUS)
        $this.subTotal = [Money]::new().jinit_Money_1($orderHistoryHashMap.get_1([OrderHistoryData]::SUBTOTAL))
        $this.total = [Money]::new().jinit_Money_1($orderHistoryHashMap.get_1([OrderHistoryData]::TOTAL))
        $this.shippingCost = [Money]::new().jinit_Money_1($orderHistoryHashMap.get_1([OrderHistoryData]::SHIPPINGCOST))
        $this.taxes = [Money]::new().jinit_Money_1($orderHistoryHashMap.get_1([OrderHistoryData]::TAX))
        ([Order]$this).setUserComments_1($orderHistoryHashMap.get_1([OrderData]::CUSTOMERCOMMENT))
        ([Order]$this).setUserCancelComments_1($orderHistoryHashMap.get_1([OrderData]::CUSTOMERCANCELCOMMENT))
        ([Order]$this).setStoreComments_1($orderHistoryHashMap.get_1([OrderData]::STORECOMMENT))
        ([Order]$this).setStoreCancelComments_1($orderHistoryHashMap.get_1([OrderData]::STORECANCELCOMMENT))
        return $this
    }
    [void] setUserName_1($value) {
        $this.userName = $value
    }
    [void] setDefaultShippingAddress_1($shippingAddress_l) {
        $this.shippingAddress = $shippingAddress_l
    }
    [void] setBillingAddress_1($billingAddress_l) {
        $this.billingAddress = $billingAddress_l
    }
    [void] setPaymentInfo_1($payment_l) {
        $this.payment = $payment_l
    }
    [void] setShipDate_1($value) {
        $this.shipDate = $value
    }
    [void] setOrderDate_1($value) {
        $this.orderDate = $value
    }
    [void] setTransDate_1($value) {
        $this.transDate = $value
    }
    [void] setCancelDate_1($value) {
        $this.cancelDate = $value
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [void] setSubTotal_1($value) {
        $this.subTotal = $value
    }
    [void] setShippingCost_1($value) {
        $this.shippingCost = $value
    }
    [void] setTaxes_1($value) {
        $this.taxes = $value
    }
    [void] setTotal_1($value) {
        $this.total = $value
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getShippingAddress_0() {
        return $this.shippingAddress
        return $null
    }
    [object] getBillingAddress_0() {
        return $this.billingAddress
        return $null
    }
    [object] getPaymentInfo_0() {
        return $this.payment
        return $null
    }
    [object] getShipDate_0() {
        return $this.shipDate
        return $null
    }
    [object] getOrderDate_0() {
        return $this.orderDate
        return $null
    }
    [object] getTransDate_0() {
        return $this.transDate
        return $null
    }
    [object] getCancelDate_0() {
        return $this.cancelDate
        return $null
    }
    [object] getStatus_0() {
        return $this.status
        return $null
    }
    [object] getSubTotal_0() {
        return $this.subTotal
        return $null
    }
    [object] getShippingCost_0() {
        return $this.shippingCost
        return $null
    }
    [object] getTaxes_0() {
        return $this.taxes
        return $null
    }
    [object] getTotal_0() {
        return $this.total
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([UserData]::USERNAME, $this.userName)
        $hashMap.put_2([OrderHistoryData]::ORDERDATE, $this.orderDate)
        $hashMap.put_2([OrderHistoryData]::SHIPPEDDATE, $this.shipDate)
        $hashMap.put_2([OrderHistoryData]::TRANSDATE, $this.transDate)
        $hashMap.put_2([OrderHistoryData]::CANCELDATE, $this.cancelDate)
        $hashMap.put_2([OrderHistoryData]::ORDERDATEFORMATTED, [Date]::new().jinit_Date_1($this.orderDate.longValue_0()).toString_0())
        $hashMap.put_2([OrderHistoryData]::SHIPPEDDATEFORMATTED, [Date]::new().jinit_Date_1($this.shipDate.longValue_0()).toString_0())
        $hashMap.put_2([OrderHistoryData]::TRANSDATEFORMATTED, [Date]::new().jinit_Date_1($this.transDate.longValue_0()).toString_0())
        $hashMap.put_2([OrderHistoryData]::CANCELDATEFORMATTED, [Date]::new().jinit_Date_1($this.cancelDate.longValue_0()).toString_0())
        $hashMap.put_2([OrderHistoryData]::STATUS, $this.status)
        $hashMap.put_2([OrderHistoryData]::SUBTOTAL, $this.subTotal.toString_0())
        $hashMap.put_2([OrderHistoryData]::TOTAL, $this.total.toString_0())
        $hashMap.put_2([OrderHistoryData]::SHIPPINGCOST, $this.shippingCost.toString_0())
        $hashMap.put_2([OrderHistoryData]::TAX, $this.taxes.toString_0())
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        $keySet = $hashMap.keySet_0()
        $keyArray = $keySet.toArray_0()
        $size = $keyArray.Length
        $node = $document.createElement_1([OrderHistoryData]::ORDERHISTORY)
        $node.appendChild_1(([Order]$this).toXmlNode_1($document))
        $billingAddressNode = $document.createElement_1([BillingAddressData]::BILLINGADDRESS)
        $billingAddressNode.appendChild_1($this.billingAddress.toXmlNode_1($document))
        $shippingAddressNode = $document.createElement_1([ShippingAddressData]::SHIPPINGADDRESS)
        $shippingAddressNode.appendChild_1($this.shippingAddress.toXmlNode_1($document))
        $node.appendChild_1($billingAddressNode)
        $node.appendChild_1($shippingAddressNode)
        $node.appendChild_1($this.payment.toXmlNode_1($document))
        $i = 0
        for (; ($i -lt $size); $i++) {
            $name = $keyArray[$i]
            $value = $hashMap.get_1($name)
            $value = [StringUtil]::getInstance_0().getNonNull_1($value)
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
        }
        return $node
        return $null
    }
    [object] getPaymentMethod_0() {
        return ([Order]$this).getPaymentMethod_0()
        return $null
    }
}


