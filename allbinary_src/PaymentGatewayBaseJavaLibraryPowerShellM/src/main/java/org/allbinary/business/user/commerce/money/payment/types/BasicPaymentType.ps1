# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class BasicPaymentType : JObject {
    [object] $name = $null
    [object] $value = $null
    [object] $paymentGatewayInterfaceFactoryInterface = $null
    [object] $paymentGatewayDomNodeFactoryInterface = $null

    [void] initFields_BasicPaymentType() {
    }
    [object] jinit_BasicPaymentType_1($paymentMethod) {
        $this.jinit_JObject_0()
        $this.initFields_BasicPaymentType()
        $this.init_1($paymentMethod)
        return $this
    }
    [object] jinit_BasicPaymentType_3($paymentMethod, $paymentGatewayInterfaceFactoryInterface_l, $paymentGatewayDomNodeFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicPaymentType()
        $this.init_1($paymentMethod)
        $this.paymentGatewayInterfaceFactoryInterface = $paymentGatewayInterfaceFactoryInterface_l
        $this.paymentGatewayDomNodeFactoryInterface = $paymentGatewayDomNodeFactoryInterface_l
        return $this
    }
    [void] init_1($paymentMethod) {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $UNDERSCORE = '_'
        $hashMap.put_2([CommonSeps]::getInstance_0().SPACE, $UNDERSCORE)
        $hashMap.put_2([AbPathData]::getInstance_0().EXTENSION_SEP, $UNDERSCORE)
        $hashMap.put_2('-', $UNDERSCORE)
        $replace = [Replace]::new().jinit_Replace_1($hashMap)
        $this.name = $replace.all_1($paymentMethod)
        $this.value = $paymentMethod
        [BasicPaymentTypeUtil]::getInstance_0().add_1($this)
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [object] getPaymentGatewayInterfaceFactoryInterface_0() {
        if (([JR]::isNull($this.paymentGatewayInterfaceFactoryInterface))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PaymentGatewayInterfaceFactoryInterface is Null'))
        }
        return $this.paymentGatewayInterfaceFactoryInterface
        return $null
    }
    [object] getPaymentGatewayDomNodeFactoryInterface_0() {
        if (([JR]::isNull($this.paymentGatewayDomNodeFactoryInterface))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PaymentGatewayDomNodeFactoryInterface is Null'))
        }
        return $this.paymentGatewayDomNodeFactoryInterface
        return $null
    }
    [object] getKey_0() {
        return $this.getName_0()
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.name)
        $vector.add_1($this.value)
        return $vector
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([PaymentGatewayData]::NAME.toString_0(), $this.name)
        $hashMap.put_2([PaymentGatewayData]::VALUE.toString_0(), $this.value)
        return $hashMap
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


