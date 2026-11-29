# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment

class PaymentFactory : JObject {

    [void] initFields_PaymentFactory() {
    }
    [object] jinit_PaymentFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentFactory()
        return $this
    }
    static [object] getInstance_1($request) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [Payment]::new().jinit_Payment_1($request)
        } catch {
            $jcaughtN68876 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68876, [Exception])) {
                $e = $jcaughtN68876
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'PaymentFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68876
            }
        }
        return $null
    }
}


