# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing

class BillingAddressesEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static BillingAddressesEntityFactory() {
        [BillingAddressesEntityFactory]::instance = [BillingAddressesEntityFactory]::new().jinit_BillingAddressesEntityFactory_0()
    }

    [void] initFields_BillingAddressesEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [BillingAddressesEntityFactory]::instance
        return $null
    }
    [object] jinit_BillingAddressesEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BillingAddressesEntityFactory()
        return $this
    }
    [object] getInstance_1($userName) {
        try {
            return [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($userName)
        } catch {
            $jcaughtN71457 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71457, [Exception])) {
                $e = $jcaughtN71457
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71457
            }
        }
        return $null
    }
}


