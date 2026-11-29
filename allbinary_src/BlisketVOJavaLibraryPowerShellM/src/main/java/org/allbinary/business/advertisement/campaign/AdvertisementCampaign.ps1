# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign

class AdvertisementCampaign : JObject {
    static [string] $jinterfaces = ' AdvertisementCampaignInterface '
    [object] $hashMap = $null

    [void] initFields_AdvertisementCampaign() {
    }
    [object] jinit_AdvertisementCampaign_1($hashMap_l) {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementCampaign()
        $this.hashMap = $hashMap_l
        return $this
    }
    [object] getComponent_0() {
        return $null
        return $null
    }
    [object] getName_0() {
        return $this.hashMap.get_1([AdvertisementCampaignData]::getInstance_0().NAME)
        return $null
    }
    [void] setComponentName_1($name) {
        $this.hashMap.put_2([DynamicObjectData]::NAME, $name)
    }
    [void] setName_1($name) {
        $this.hashMap.put_2([AdvertisementCampaignData]::getInstance_0().NAME, $name)
    }
    [object] search_1($advertisementSearchInterface) {
        return $null
        return $null
    }
}


