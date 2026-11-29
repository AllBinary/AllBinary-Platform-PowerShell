# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class CreditCardTypeFactory : JObject {
    [object] $VISA = $null
    [object] $MASTERCARD = $null
    [object] $DISCOVER = $null
    [object] $AMERICANEXPRESS = $null
    static [object] $instance = $null

    static CreditCardTypeFactory() {
        [CreditCardTypeFactory]::instance = [CreditCardTypeFactory]::new().jinit_CreditCardTypeFactory_0()
    }

    [void] initFields_CreditCardTypeFactory() {
        $this.VISA = [CreditCardType]::new().jinit_CreditCardType_1('Visa')
        $this.MASTERCARD = [CreditCardType]::new().jinit_CreditCardType_1('MasterCard')
        $this.DISCOVER = [CreditCardType]::new().jinit_CreditCardType_1('Discover')
        $this.AMERICANEXPRESS = [CreditCardType]::new().jinit_CreditCardType_1('AMX')
    }

    [object] jinit_CreditCardTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CreditCardTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CreditCardTypeFactory]::instance
        return $null
    }
}


