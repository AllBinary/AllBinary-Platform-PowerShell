# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class AdvertisementData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    static [object] $instance = $null

    static AdvertisementData() {
        [AdvertisementData]::instance = [AdvertisementData]::new().jinit_AdvertisementData_0()
    }

    [void] initFields_AdvertisementData() {
        $this.NAME = 'ADVERTISEMENT_NAME'
        $this.DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION'
    }
    static [object] getInstance_0() {
        return [AdvertisementData]::instance
        return $null
    }
    [object] jinit_AdvertisementData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementData()
        return $this
    }
}


