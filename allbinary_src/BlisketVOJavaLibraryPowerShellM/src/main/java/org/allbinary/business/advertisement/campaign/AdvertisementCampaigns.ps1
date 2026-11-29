# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign

class AdvertisementCampaigns : JObject {
    static [string] $jinterfaces = ' AdvertisementCampaignsInterface '
    [object] $advertisementsVector = $null

    [void] initFields_AdvertisementCampaigns() {
    }
    [object] jinit_AdvertisementCampaigns_1($vector) {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementCampaigns()
        $this.advertisementsVector = $this.advertisementsVector
        return $this
    }
    [void] add_1($advertisementInterface) {
        $this.advertisementsVector.add_1($advertisementInterface)
    }
    [object] get_1($index) {
        return $this.advertisementsVector.get_1($index)
        return $null
    }
    [object] size_0() {
        return $this.advertisementsVector.size_0()
        return $null
    }
    [object] isEnabled_0() {
        return $true
        return $null
    }
    [object] search_1($advertisementSearchInterface) {
        return $null
        return $null
    }
}


