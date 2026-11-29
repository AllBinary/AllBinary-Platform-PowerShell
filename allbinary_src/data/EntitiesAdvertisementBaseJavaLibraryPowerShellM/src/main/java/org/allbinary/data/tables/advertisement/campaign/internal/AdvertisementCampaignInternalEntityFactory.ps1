# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.campaign.internal

class AdvertisementCampaignInternalEntityFactory : JObject {
    static [object] $CLASSNAME = 'org.allbinary.data.tables.AdvertisementCampaignEntity'

    [void] initFields_AdvertisementCampaignInternalEntityFactory() {
    }
    [object] jinit_AdvertisementCampaignInternalEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementCampaignInternalEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [AdvertisementCampaignInternalEntity]::new().jinit_AdvertisementCampaignInternalEntity_0()
        } catch {
            $jcaughtN71128 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71128, [Exception])) {
                $e = $jcaughtN71128
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'AdvertisementCampaignEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71128
            }
        }
        return $null
    }
}


