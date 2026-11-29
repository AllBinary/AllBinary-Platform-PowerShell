# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

class PaymentGatewayEntityFactory : JObject {

    [void] initFields_PaymentGatewayEntityFactory() {
    }
    [object] jinit_PaymentGatewayEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [PaymentGatewayEntity]::new().jinit_PaymentGatewayEntity_0()
        } catch {
            $jcaughtN71487 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71487, [Exception])) {
                $e = $jcaughtN71487
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'PaymentGatewayEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71487
            }
        }
        return $null
    }
}


