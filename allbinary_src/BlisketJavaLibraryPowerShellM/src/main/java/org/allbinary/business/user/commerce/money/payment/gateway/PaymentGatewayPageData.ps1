# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayPageData : JObject {
    [object] $MAKEPAYMENT = $null
    [object] $CHECKOUT = $null
    [object] $SHIPPING = $null
    [object] $SHIPPINGADDRESS = $null
    [object] $SHIPPINGADDRESSACTION = $null
    [object] $BILLINGADDRESS = $null
    [object] $PAYMENT = $null
    [object] $AUTHORIZE = $null
    [object] $FINISH = $null
    static [object] $EXTENSION = '.jsp'
    static [object] $NAME = $null
    static [object] $FORWARDMAKEPAYMENT = 'MakePayment.jsp'
    static [object] $PAYMENTOPTIONS = $null
    static [object] $STARTCHECKOUT = $null

    static PaymentGatewayPageData() {
        [PaymentGatewayPageData]::NAME = [StringUtil]::getInstance_0().EMPTY_STRING
        [PaymentGatewayPageData]::PAYMENTOPTIONS = ('PaymentOptions' + [PaymentGatewayPageData]::EXTENSION)
        [PaymentGatewayPageData]::STARTCHECKOUT = ('StartCheckout' + [PaymentGatewayPageData]::EXTENSION)
    }

    [void] initFields_PaymentGatewayPageData() {
    }
    [object] jinit_PaymentGatewayPageData_2($location, $paymentMethod) {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayPageData()
        $paymentMethodString = ([PaymentGatewayPageData]::NAME + $paymentMethod)
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($location)
        $stringBuffer.append_1('MakePayment')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.MAKEPAYMENT = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('Checkout')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.CHECKOUT = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('Shipping')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.SHIPPING = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('ShippingAddress')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.SHIPPINGADDRESS = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('ShippingAddressAction')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.SHIPPINGADDRESSACTION = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('BillingAddress')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.BILLINGADDRESS = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('Payment')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.PAYMENT = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('Authorize')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.AUTHORIZE = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($paymentMethodString)
        $stringBuffer.append_1('PaymentFinish')
        $stringBuffer.append_1([PaymentGatewayPageData]::EXTENSION)
        $this.FINISH = $stringBuffer.toString_0()
        return $this
    }
}


