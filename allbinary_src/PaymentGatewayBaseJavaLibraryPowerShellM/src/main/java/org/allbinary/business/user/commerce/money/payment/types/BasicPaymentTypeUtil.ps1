# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class BasicPaymentTypeUtil : JObject {
    [object] $paymentTypeVector = $null
    static [object] $instance = $null

    static BasicPaymentTypeUtil() {
        [BasicPaymentTypeUtil]::instance = [BasicPaymentTypeUtil]::new().jinit_BasicPaymentTypeUtil_0()
    }

    [void] initFields_BasicPaymentTypeUtil() {
        $this.paymentTypeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    
    static [object] getInstance_0() {
        return [BasicPaymentTypeUtil]::instance
        return $null
    }
    [object] jinit_BasicPaymentTypeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicPaymentTypeUtil()
        return $this
    }
    [void] add_1($paymentType) {
        $this.paymentTypeVector.add_1($paymentType)
    }
    [object] get_1($paymentTypeString) {
        $size = $this.paymentTypeVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $paymentType = $this.paymentTypeVector.get_1($i)
            if (($paymentType.getName_0().compareTo_1($paymentTypeString) -eq 0)) {
                return $paymentType
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unknown PaymentType: ' + $paymentTypeString)))
        return $null
    }
    [object] isContain_1($paymentType) {
        return $this.paymentTypeVector.contains_1($paymentType)
        return $null
    }
    [object] difference_1($a_PaymentTypeVector) {
        $diff = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $this.paymentTypeVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $paymentType = $this.paymentTypeVector.get_1($i)
            if ((-not $a_PaymentTypeVector.contains_1($paymentType))) {
                $diff.add_1($paymentType)
            }
        }
        return $diff
        return $null
    }
}


