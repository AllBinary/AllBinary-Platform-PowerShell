# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class CreditCardType : JObject {
    [object] $name = $null
    static [object] $MAXLEN = 19

    [void] initFields_CreditCardType() {
    }
    [object] jinit_CreditCardType_1($cardType) {
        $this.jinit_JObject_0()
        $this.initFields_CreditCardType()
        $this.name = $cardType
        return $this
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


