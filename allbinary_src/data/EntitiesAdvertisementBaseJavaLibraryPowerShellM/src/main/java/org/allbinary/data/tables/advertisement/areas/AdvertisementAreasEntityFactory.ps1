# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.areas

class AdvertisementAreasEntityFactory : JObject {
    static [object] $CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity'

    [void] initFields_AdvertisementAreasEntityFactory() {
    }
    [object] jinit_AdvertisementAreasEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementAreasEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [AdvertisementAreasEntity]::new().jinit_AdvertisementAreasEntity_0()
        } catch {
            $jcaughtN71065 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71065, [Exception])) {
                $e = $jcaughtN71065
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'AdvertisementAreasEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71065
            }
        }
        return $null
    }
}


