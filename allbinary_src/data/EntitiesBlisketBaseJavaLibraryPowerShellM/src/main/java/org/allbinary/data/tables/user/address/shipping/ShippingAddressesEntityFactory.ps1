# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping

class ShippingAddressesEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ShippingAddressesEntityFactory() {
        [ShippingAddressesEntityFactory]::instance = [ShippingAddressesEntityFactory]::new().jinit_ShippingAddressesEntityFactory_0()
    }

    [void] initFields_ShippingAddressesEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ShippingAddressesEntityFactory]::instance
        return $null
    }
    [object] jinit_ShippingAddressesEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShippingAddressesEntityFactory()
        return $this
    }
    [object] getInstance_1($userName) {
        try {
            return [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($userName)
        } catch {
            $jcaughtN71457 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71457, [Exception])) {
                $e = $jcaughtN71457
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getShippingAddressesEntityInstance()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71457
            }
        }
        return $null
    }
}


