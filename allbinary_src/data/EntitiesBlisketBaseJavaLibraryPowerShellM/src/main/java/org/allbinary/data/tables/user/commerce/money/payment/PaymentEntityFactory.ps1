# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment

class PaymentEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static PaymentEntityFactory() {
        [PaymentEntityFactory]::instance = [PaymentEntityFactory]::new().jinit_PaymentEntityFactory_0()
    }

    [void] initFields_PaymentEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PaymentEntityFactory]::instance
        return $null
    }
    [object] jinit_PaymentEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentEntityFactory()
        return $this
    }
    [object] getPaymentEntityInstance_0() {
        try {
            return [PaymentEntity]::new().jinit_PaymentEntity_0()
        } catch {
            $jcaughtN71262 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71262, [Exception])) {
                $e = $jcaughtN71262
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71262
            }
        }
        return $null
    }
}


