# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order

class OrderItemsEntityFactory : JObject {

    [void] initFields_OrderItemsEntityFactory() {
    }
    [object] jinit_OrderItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderItemsEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [OrderItemsEntity]::new().jinit_OrderItemsEntity_0()
        } catch {
            $jcaughtN71273 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71273, [Exception])) {
                $e = $jcaughtN71273
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'OrderItemsEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71273
            }
        }
        return $null
    }
}


