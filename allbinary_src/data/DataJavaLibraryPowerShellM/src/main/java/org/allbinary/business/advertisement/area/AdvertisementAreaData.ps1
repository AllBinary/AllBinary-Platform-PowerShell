# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area

class AdvertisementAreaData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    [object] $CONSTRAINTS = $null
    static [object] $instance = $null

    static AdvertisementAreaData() {
        [AdvertisementAreaData]::instance = [AdvertisementAreaData]::new().jinit_AdvertisementAreaData_0()
    }

    [void] initFields_AdvertisementAreaData() {
        $this.NAME = 'ADVERTISEMENT_NAME'
        $this.DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION'
        $this.CONSTRAINTS = 'ADVERTISEMENT_CONSTRAINTS'
    }
    static [object] getInstance_0() {
        return [AdvertisementAreaData]::instance
        return $null
    }
    [object] jinit_AdvertisementAreaData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementAreaData()
        return $this
    }
}


