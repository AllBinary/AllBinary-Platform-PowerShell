# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

class PaymentProcessorInterfaceFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static PaymentProcessorInterfaceFactory() {
        [PaymentProcessorInterfaceFactory]::instance = [PaymentProcessorInterfaceFactory]::new().jinit_PaymentProcessorInterfaceFactory_0()
    }

    [void] initFields_PaymentProcessorInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PaymentProcessorInterfaceFactory]::instance
        return $null
    }
    [object] jinit_PaymentProcessorInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentProcessorInterfaceFactory()
        return $this
    }
    [object] getInstance_1($transformInfoInterface) {
        try {
            $paymentTransactionInterface = [PaymentTransactionInterfaceRequestFactory]::getInstance_0().getInstance_1($transformInfoInterface)
            $gatewayName = $paymentTransactionInterface.getOrderHistory_0().getPaymentMethod_0()
            if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($gatewayName))) {
                $paymentType = [PaymentTypeUtil]::getInstance_0().get_1($gatewayName)
                $paymentProcessorInterfaceFactoryInterface = $paymentType.getPaymentProcessorInterfaceFactoryInterface_0()
                return $paymentProcessorInterfaceFactoryInterface.getInstance_2($transformInfoInterface, $paymentTransactionInterface)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Error Getting PaymentProcessorInterface'))
        } catch {
            $jcaughtN70676 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70676, [Exception])) {
                $e = $jcaughtN70676
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70676
            }
        }
        return $null
    }
}


