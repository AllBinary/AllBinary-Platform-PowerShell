# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class PaymentTransactionInterfaceFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static PaymentTransactionInterfaceFactory() {
        [PaymentTransactionInterfaceFactory]::instance = [PaymentTransactionInterfaceFactory]::new().jinit_PaymentTransactionInterfaceFactory_0()
    }

    [void] initFields_PaymentTransactionInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PaymentTransactionInterfaceFactory]::instance
        return $null
    }
    [object] jinit_PaymentTransactionInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentTransactionInterfaceFactory()
        return $this
    }
    [object] getInstance_1($orderReview) {
        try {
            $gatewayName = $orderReview.getPaymentMethod_0()
            if ((-not [JR]::isNull($gatewayName))) {
                $paymentType = [PaymentTypeUtil]::getInstance_0().get_1($gatewayName)
                $paymentTransactionInterfaceFactoryInterface = $paymentType.getPaymentTransactionInterfaceFactoryInterface_0()
                $paymentTransactionInterface = $paymentTransactionInterfaceFactoryInterface.getInstance_1($orderReview)
                return $paymentTransactionInterface
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1((('Failed to create PaymentTransactionInterface: ' + 'GatewayName is: ') + $gatewayName)))
        } catch {
            $jcaughtN70624 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70624, [Exception])) {
                $e = $jcaughtN70624
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4('Failed to generate test data', $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70624
            }
        }
        return $null
    }
}


