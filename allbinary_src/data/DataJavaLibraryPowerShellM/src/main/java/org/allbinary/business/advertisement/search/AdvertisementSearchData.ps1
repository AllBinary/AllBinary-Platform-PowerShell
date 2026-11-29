# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.search

class AdvertisementSearchData : JObject {
    [object] $TITLE = $null
    [object] $PRICE = $null
    [object] $RELEVANCY = $null
    [object] $POPULARITY = $null
    static [object] $instance = $null

    static AdvertisementSearchData() {
        [AdvertisementSearchData]::instance = [AdvertisementSearchData]::new().jinit_AdvertisementSearchData_0()
    }

    [void] initFields_AdvertisementSearchData() {
        $this.TITLE = 'AFFILIATE_TITLE'
        $this.PRICE = 'AFFILIATE_PRICE'
        $this.RELEVANCY = 'AFFILIATE_RELEVANCY'
        $this.POPULARITY = 'AFFILIATE_POPULARITY'
    }
    static [object] getInstance_0() {
        return [AdvertisementSearchData]::instance
        return $null
    }
    [object] jinit_AdvertisementSearchData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementSearchData()
        return $this
    }
}


