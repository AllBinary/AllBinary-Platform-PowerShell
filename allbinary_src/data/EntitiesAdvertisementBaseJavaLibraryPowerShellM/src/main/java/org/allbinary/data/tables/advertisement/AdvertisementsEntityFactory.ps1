# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement

class AdvertisementsEntityFactory : JObject {
    static [object] $CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity'

    [void] initFields_AdvertisementsEntityFactory() {
    }
    [object] jinit_AdvertisementsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementsEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [AdvertisementsEntity]::new().jinit_AdvertisementsEntity_0()
        } catch {
            $jcaughtN71053 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71053, [Exception])) {
                $e = $jcaughtN71053
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'AdvertisementEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71053
            }
        }
        return $null
    }
}


