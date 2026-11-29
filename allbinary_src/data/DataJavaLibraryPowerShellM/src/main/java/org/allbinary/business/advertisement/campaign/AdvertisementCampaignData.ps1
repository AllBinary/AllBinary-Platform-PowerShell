# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign

class AdvertisementCampaignData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    [object] $CONFIG = $null
    static [object] $instance = $null

    static AdvertisementCampaignData() {
        [AdvertisementCampaignData]::instance = [AdvertisementCampaignData]::new().jinit_AdvertisementCampaignData_0()
    }

    [void] initFields_AdvertisementCampaignData() {
        $this.NAME = 'ADVERTISEMENTCAMPAIGN_NAME'
        $this.DESCRIPTION = 'ADVERTISEMENTCAMPAIGN_DESCRIPTION'
        $this.CONFIG = 'ADVERTISEMENTCAMPAIGN_CONFIG'
    }
    static [object] getInstance_0() {
        return [AdvertisementCampaignData]::instance
        return $null
    }
    [object] jinit_AdvertisementCampaignData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementCampaignData()
        return $this
    }
}


