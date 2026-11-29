# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order

class OrderHistoryEntityFactory : JObject {

    [void] initFields_OrderHistoryEntityFactory() {
    }
    [object] jinit_OrderHistoryEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderHistoryEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [OrderHistoryEntity]::new().jinit_OrderHistoryEntity_0()
        } catch {
            $jcaughtN71852 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71852, [Exception])) {
                $e = $jcaughtN71852
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'OrderHistoryEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71852
            }
        }
        return $null
    }
}


