# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFrontsData : JObject {
    [object] $TYPE = $null
    [object] $RETAIL = $null
    [object] $SUBSCRIPTION = $null
    [object] $AUCTION = $null
    [object] $NEWS = $null
    [object] $BLOG = $null
    [object] $FORUM = $null
    static [object] $instance = $null

    static StoreFrontsData() {
        [StoreFrontsData]::instance = [StoreFrontsData]::new().jinit_StoreFrontsData_0()
    }

    [void] initFields_StoreFrontsData() {
        $this.TYPE = 'STOREFRONTS_TYPE'
        $this.RETAIL = 'STOREFRONTS_RETAIL'
        $this.SUBSCRIPTION = 'STOREFRONTS_SUBSCRIPTION'
        $this.AUCTION = 'STOREFRONTS_AUCTION'
        $this.NEWS = 'STOREFRONTS_NEWS'
        $this.BLOG = 'STOREFRONTS_BLOG'
        $this.FORUM = 'STOREFRONTS_FORUM'
    }

    [object] jinit_StoreFrontsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontsData()
        return $this
    }
    static [object] getInstance_0() {
        return [StoreFrontsData]::instance
        return $null
    }
}


