# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class ItemFactoryUnused : JObject {

    [void] initFields_ItemFactoryUnused() {
    }
    [object] jinit_ItemFactoryUnused_0() {
        $this.jinit_JObject_0()
        $this.initFields_ItemFactoryUnused()
        return $this
    }
    static [object] getInstance_1([object]$hashMap) {
        return [Item]::new().jinit_Item_1($hashMap)
        return $null
    }
    static [object] getInstance_1([object]$request) {
        return [Item]::new().jinit_Item_1([RequestParams]::new().jinit_RequestParams_1($request).toHashMap_0())
        return $null
    }
}


