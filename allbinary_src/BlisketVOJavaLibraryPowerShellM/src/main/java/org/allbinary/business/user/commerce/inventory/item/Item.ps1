# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class Item : BasicItem {
    static [string] $jinterfaces = ' OrderItemInterface '
    [object] $group = $null
    [object] $tax = $null
    [object] $shippingType = $null
    [object] $shippingCost = $null
    [object] $shippedDate = $null
    [object] $shippingAddress = $null
    [object] $special = $null

    [void] initFields_Item() {
    }
    [object] jinit_Item_1($itemHashMap) {
        $this.jinit_BasicItem_1($itemHashMap)
        $this.initFields_Item()
        $this.setData_1($itemHashMap)
        return $this
    }
    [object] jinit_Item_0() {
        $this.jinit_BasicItem_0()
        $this.initFields_Item()
        $EMPTY = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.group = $EMPTY
        $this.tax = $EMPTY
        $this.shippingType = $EMPTY
        $this.shippingCost = $EMPTY
        $this.shippingAddress = [StreetAddress]::new().jinit_StreetAddress_0()
        return $this
    }
    [void] setData_1($itemHashMap) {
        $this.group = $itemHashMap.get_1([ShippingMethodData]::GROUP)
        $this.tax = $itemHashMap.get_1([OrderHistoryData]::TAX)
        $this.shippingType = $itemHashMap.get_1([ShippingMethodData]::NAME)
        $this.shippingCost = $itemHashMap.get_1([ShippingMethodData]::COST)
        $this.shippedDate = $itemHashMap.get_1([OrderHistoryData]::SHIPPEDDATE)
        $itemHashMap.put_2([StreetAddressData]::NAME, $itemHashMap.get_1([ShippingAddressData]::NAME))
        $itemHashMap.put_2([StreetAddressData]::STREET, $itemHashMap.get_1([ShippingAddressData]::STREET))
        $itemHashMap.put_2([StreetAddressData]::CITY, $itemHashMap.get_1([ShippingAddressData]::CITY))
        $itemHashMap.put_2([StreetAddressData]::STATE, $itemHashMap.get_1([ShippingAddressData]::STATE))
        $itemHashMap.put_2([StreetAddressData]::CODE, $itemHashMap.get_1([ShippingAddressData]::CODE))
        $itemHashMap.put_2([StreetAddressData]::COUNTRY, $itemHashMap.get_1([ShippingAddressData]::COUNTRY))
        $this.shippingAddress = [StreetAddress]::new().jinit_StreetAddress_1($itemHashMap)
    }
    [void] setGroup_1($value) {
        $this.group = $value
    }
    [void] setTax_1($value) {
        $this.tax = $value
    }
    [void] setShippingType_1($value) {
        $this.shippingType = $value
    }
    [void] setShippingCost_1($value) {
        $this.shippingCost = $value
    }
    [void] setShippingAddress_1($value) {
        $this.shippingAddress = $value
    }
    [void] setSpecial_1($value) {
        $this.special = $value
    }
    [object] getGroup_0() {
        return $this.group
        return $null
    }
    [object] getTax_0() {
        return $this.tax
        return $null
    }
    [object] getShippingType_0() {
        return $this.shippingType
        return $null
    }
    [object] getShippingCost_0() {
        return $this.shippingCost
        return $null
    }
    [object] getShippingAddress_0() {
        return $this.shippingAddress
        return $null
    }
    [object] getSpecial_0() {
        return $this.special
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = ([BasicItem]$this).toHashMap_0()
        $hashMap.put_2([ShippingMethodData]::GROUP, $this.group)
        $hashMap.put_2([OrderHistoryData]::TAX, $this.tax)
        $hashMap.put_2([ShippingMethodData]::NAME, $this.shippingType)
        $hashMap.put_2([ShippingMethodData]::COST, $this.shippingCost)
        $hashMap.put_2([OrderHistoryData]::SHIPPEDDATE, $this.shippedDate)
        $hashMap.put_2([EntryData]::getInstance_0().SPECIAL, $this.special)
        return $hashMap
        return $null
    }
}


