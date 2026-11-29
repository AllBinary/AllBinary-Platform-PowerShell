# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area

class AdvertisementArea : JObject {
    static [string] $jinterfaces = ' AdvertisementAreaInterface '
    [object] $name = $null
    [object] $storeName = $null
    [object] $description = $null
    [object] $advertisementAreaConstraintsInterface = $null
    [object] $campaign = $null

    [void] initFields_AdvertisementArea() {
    }
    [object] jinit_AdvertisementArea_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementArea()
        $this.name = $hashMap.get_1([AdvertisementAreaData]::getInstance_0().NAME)
        $this.storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        $this.description = $hashMap.get_1([AdvertisementAreaData]::getInstance_0().DESCRIPTION)
        $constraintsDomString = $hashMap.get_1([AdvertisementAreaData]::getInstance_0().CONSTRAINTS)
        $document = [DomDocumentHelper]::create_1($constraintsDomString)
        $this.advertisementAreaConstraintsInterface = [AdvertisementAreaConstraints]::new().jinit_AdvertisementAreaConstraints_1($document)
        $this.campaign = $hashMap.get_1([AdvertisementCampaignData]::getInstance_0().NAME)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [object] getConstraints_0() {
        return $this.advertisementAreaConstraintsInterface
        return $null
    }
    [object] getCampaign_0() {
        return $this.campaign
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [void] setStoreName_1($storeName_l) {
        $this.storeName = $storeName_l
    }
    [void] setDescription_1($description_l) {
        $this.description = $description_l
    }
    [void] setConstraints_1($advertisementConstraintsInterface) {
        $this.advertisementAreaConstraintsInterface = $this.advertisementAreaConstraintsInterface
    }
    [void] setCampaign_1($campaign_l) {
        $this.campaign = $campaign_l
    }
}


