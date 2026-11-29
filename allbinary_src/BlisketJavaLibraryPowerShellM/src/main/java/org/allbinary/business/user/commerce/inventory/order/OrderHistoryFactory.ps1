# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order

class OrderHistoryFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_OrderHistoryFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderHistoryFactory()
        return $this
    }
    static [object] getInstance_1($id) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $orderHistoryEntityInterface = [OrderHistoryEntity]::new().jinit_OrderHistoryEntity_0()
            return $orderHistoryEntityInterface.getOrder_1($id)
        } catch {
            $jcaughtN72999 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72999, [Exception])) {
                $e = $jcaughtN72999
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $logUtil_l.put_4($commonStrings.EXCEPTION, 'OrderHistoryFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN72999
            }
        }
        return $null
    }
}


