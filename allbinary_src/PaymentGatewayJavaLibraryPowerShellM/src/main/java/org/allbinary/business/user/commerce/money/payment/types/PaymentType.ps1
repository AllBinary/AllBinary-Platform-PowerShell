# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class PaymentType : JObject {
    [object] $basicPaymentType = $null
    [object] $paymentTransactionInterfaceFactoryInterface = $null
    [object] $paymentProcessorInterfaceFactoryInterface = $null

    [void] initFields_PaymentType() {
    }
    [object] jinit_PaymentType_1($basicPaymentType_l) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentType()
        $this.basicPaymentType = $basicPaymentType_l
        $this.paymentTransactionInterfaceFactoryInterface = $null
        $this.paymentProcessorInterfaceFactoryInterface = $null
        [PaymentTypeUtil]::getInstance_0().add_1($this)
        return $this
    }
    [object] jinit_PaymentType_3($basicPaymentType_l, $paymentTransactionInterfaceFactoryInterface_l, $paymentProcessorInterfaceFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentType()
        $this.basicPaymentType = $basicPaymentType_l
        $this.paymentTransactionInterfaceFactoryInterface = $paymentTransactionInterfaceFactoryInterface_l
        $this.paymentProcessorInterfaceFactoryInterface = $paymentProcessorInterfaceFactoryInterface_l
        [PaymentTypeUtil]::getInstance_0().add_1($this)
        return $this
    }
    [object] getPaymentTransactionInterfaceFactoryInterface_0() {
        if (([JR]::isNull($this.paymentTransactionInterfaceFactoryInterface))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PaymentTransactionInterfaceFactoryInterface is Null'))
        }
        return $this.paymentTransactionInterfaceFactoryInterface
        return $null
    }
    [object] getPaymentProcessorInterfaceFactoryInterface_0() {
        if (([JR]::isNull($this.paymentProcessorInterfaceFactoryInterface))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PaymentProcessorInterfaceFactoryInterface is Null'))
        }
        return $this.paymentProcessorInterfaceFactoryInterface
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.addAllList_1($this.getBasicPaymentType_0().toVector_0())
        if ((-not [JR]::isNull($this.paymentTransactionInterfaceFactoryInterface))) {
            $vector.add_1([JR]::getClass($this.paymentTransactionInterfaceFactoryInterface).getName_0())
        }
        if ((-not [JR]::isNull($this.paymentProcessorInterfaceFactoryInterface))) {
            $vector.add_1([JR]::getClass($this.paymentProcessorInterfaceFactoryInterface).getName_0())
        }
        return $vector
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.putAll_1($this.getBasicPaymentType_0().toHashMap_0())
        if ((-not [JR]::isNull($this.paymentTransactionInterfaceFactoryInterface))) {
            $hashMap.put_2([PaymentGatewayData]::PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE.toString_0(), [JR]::getClass($this.paymentTransactionInterfaceFactoryInterface).getName_0())
        }
        if ((-not [JR]::isNull($this.paymentProcessorInterfaceFactoryInterface))) {
            $hashMap.put_2([PaymentGatewayData]::PAYMENTPROCESSORINTERFACEFACTORYINTERFACE.toString_0(), [JR]::getClass($this.paymentProcessorInterfaceFactoryInterface).getName_0())
        }
        return $hashMap
        return $null
    }
    [object] getBasicPaymentType_0() {
        return $this.basicPaymentType
        return $null
    }
}


