# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayInterfaceFactory : JObject {
    static [string] $jinterfaces = ' PaymentGatewayInterfaceFactoryInterface '
    [object] $logUtil = $null

    [void] initFields_PaymentGatewayInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewayInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayInterfaceFactory()
        return $this
    }
    [object] getInstance_1([object]$httpServletRequest) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                $this.logUtil.putF_3('Getting', $this, $commonStrings.GET_INSTANCE)
            }
            return $this.getInstance_1([RequestParams]::new().jinit_RequestParams_1($httpServletRequest).toHashMap_0())
        } catch {
            $jcaughtN70575 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70575, [Exception])) {
                $e = $jcaughtN70575
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInstance(HttpServletRequest)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70575
            }
        }
        return $null
    }
    [object] getInstance_1([object]$paymentType) {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([PaymentGatewayData]::NAME.toString_0(), $paymentType.getName_0())
        return $this.getInstance_1($hashMap)
        return $null
    }
    [object] getInstance_1([object]$hashMap) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $gatewayName = $hashMap.get_1([PaymentGatewayData]::NAME.toString_0())
            $paymentType = [BasicPaymentTypeUtil]::getInstance_0().get_1($gatewayName)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                $this.logUtil.putF_3(((('Getting PaymentGatewayInterface for PaymentType: ' + $paymentType.getName_0()) + ' with: ') + [JR]::str($hashMap)), $this, $commonStrings.GET_INSTANCE)
            }
            $paymentGatewayInterfaceFactoryInterface = $paymentType.getPaymentGatewayInterfaceFactoryInterface_0()
            return $paymentGatewayInterfaceFactoryInterface.getInstance_1($hashMap)
        } catch {
            $jcaughtN71220 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71220, [Exception])) {
                $e = $jcaughtN71220
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71220
            }
        }
        return $null
    }
}


