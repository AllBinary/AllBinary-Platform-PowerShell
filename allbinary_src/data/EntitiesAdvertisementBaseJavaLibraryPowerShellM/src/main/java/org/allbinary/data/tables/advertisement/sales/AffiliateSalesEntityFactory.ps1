# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales

class AffiliateSalesEntityFactory : JObject {
    static [object] $CLASSNAME = 'org.allbinary.data.tables.AffiliatesSalesEntity'

    [void] initFields_AffiliateSalesEntityFactory() {
    }
    [object] jinit_AffiliateSalesEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AffiliateSalesEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [AffiliateSalesEntity]::new().jinit_AffiliateSalesEntity_0()
        } catch {
            $jcaughtN71041 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71041, [Exception])) {
                $e = $jcaughtN71041
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'AffiliateEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71041
            }
        }
        return $null
    }
}


