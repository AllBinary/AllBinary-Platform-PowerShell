# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $paymentGatewayInterface = $null

    [void] initFields_PaymentGatewayMapping() {
    }
    [object] jinit_PaymentGatewayMapping_1($paymentGatewayInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayMapping()
        $this.paymentGatewayInterface = $paymentGatewayInterface_l
        return $this
    }
    [object] toHashMap_0() {
        return $this.paymentGatewayInterface.toHashMap_1($false)
        return $null
    }
    [object] toVector_0() {
        return $this.paymentGatewayInterface.toVector_1($false)
        return $null
    }
    [object] getKey_0() {
        return $this.paymentGatewayInterface.getKey_0()
        return $null
    }
}


