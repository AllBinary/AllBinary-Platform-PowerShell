# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order

class Order : JObject {
    static [string] $jinterfaces = ' OrderInterface Serializable '
    [object] $basket = $null
    [object] $paymentMethod = $null
    [object] $shippingType = $null
    [object] $storeName = $null
    [object] $special = $null
    [object] $id = $null
    [object] $userComment = $null
    [object] $userCancelComment = $null
    [object] $storeComment = $null
    [object] $storeCancelComment = $null

    [void] initFields_Order() {
    }
    [object] jinit_Order_1($basket_l) {
        $this.jinit_JObject_0()
        $this.initFields_Order()
        $this.basket = $basket_l
        $this.id = $null
        $this.shippingType = [StringUtil]::getInstance_0().EMPTY_STRING
        return $this
    }
    [object] jinit_Order_6($storeName_l, $basket_l, $id_l, $shippingType_l, $special_l, $paymentMethod_l) {
        $this.jinit_JObject_0()
        $this.initFields_Order()
        $this.storeName = $storeName_l
        $this.basket = $basket_l
        $this.id = $id_l
        $this.shippingType = $shippingType_l
        $this.special = $special_l
        $this.paymentMethod = $paymentMethod_l
        return $this
    }
    [object] isIdValid_0() {
        if ((((([JR]::isNull($this.getId_0())) -or ($this.getId_0().compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -eq 0)) -or ($this.getId_0().length_0() -gt [OrderHistoryData]::MAXIDLEN)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.getId_0())))) {
            return $false
        }
        return $true
        return $null
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] getIdValidationInfo_0() {
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        if ((((([JR]::isNull($this.getId_0())) -or ($this.getId_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ($this.getId_0().length_0() -gt [OrderHistoryData]::MAXIDLEN)) -or (-not [StringValidationUtil]::getInstance_0().isNumber_1($this.getId_0())))) {
            return (('Please enter a valid order Id < ' + [JR]::str([OrderHistoryData]::MAXIDLEN)) + ' digits in length.<br>')
        }
        return $EMPTY_STRING
        return $null
    }
    [void] setShippingMethod_1($shippingType_l) {
        $this.shippingType = $shippingType_l
    }
    [void] setPaymentMethod_1($value) {
        $this.paymentMethod = $value
    }
    [void] setSpecial_1($special_l) {
        $this.special = $special_l
    }
    [void] setId_1($value) {
        $this.id = $value
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [void] setUserComments_1($value) {
        $this.userComment = $value
    }
    [void] setUserCancelComments_1($value) {
        $this.userCancelComment = $value
    }
    [void] setStoreComments_1($value) {
        $this.storeComment = $value
    }
    [void] setStoreCancelComments_1($value) {
        $this.storeCancelComment = $value
    }
    [object] getBasket_0() {
        return $this.basket
        return $null
    }
    [object] getShippingMethod_0() {
        return $this.shippingType
        return $null
    }
    [object] getPaymentMethod_0() {
        return $this.paymentMethod
        return $null
    }
    [object] getSpecial_0() {
        return $this.special
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [object] getUserComments_0() {
        return $this.userComment
        return $null
    }
    [object] getUserCancelComments_0() {
        return $this.userCancelComment
        return $null
    }
    [object] getStoreComments_0() {
        return $this.storeComment
        return $null
    }
    [object] getStoreCancelComments_0() {
        return $this.storeCancelComment
        return $null
    }
    [object] reviewOrder_1($paymentMethod_l) {
        return 'Create your own Order.reviewOrder'
        return $null
    }
    [object] viewOrder_1($paymentMethod_l) {
        return 'Create your own Order.viewOrder'
        return $null
    }
    [object] emailOrder_3($userName, $paymentMethod_l, $storeFrontInterface) {
        return 'Create your own Order.emailOrder'
        return $null
    }
    [object] toHashMapOrder_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([PaymentData]::METHOD, $this.paymentMethod)
        $hashMap.put_2([ShippingMethodData]::NAME, $this.shippingType)
        $hashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
        $hashMap.put_2([EntryData]::getInstance_0().SPECIAL, $this.special)
        $hashMap.put_2([OrderData]::ID, $this.id)
        $hashMap.put_2([OrderData]::CUSTOMERCOMMENT, $this.userComment)
        $hashMap.put_2([OrderData]::CUSTOMERCANCELCOMMENT, $this.userCancelComment)
        $hashMap.put_2([OrderData]::STORECOMMENT, $this.storeComment)
        $hashMap.put_2([OrderData]::STORECANCELCOMMENT, $this.storeCancelComment)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMapOrder_0()
        $keySet = $hashMap.keySet_0()
        $keyArray = $keySet.toArray_0()
        $size = $keyArray.Length
        $node = $document.createElement_1([OrderData]::ORDER)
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
}


