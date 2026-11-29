# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class TenderTypeFactory : JObject {
    [object] $CREDITCARD = $null
    [object] $CHECK = $null
    [object] $ACH = $null
    static [object] $instance = $null

    static TenderTypeFactory() {
        [TenderTypeFactory]::instance = [TenderTypeFactory]::new().jinit_TenderTypeFactory_0()
    }

    [void] initFields_TenderTypeFactory() {
        $this.CREDITCARD = [TenderType]::new().jinit_TenderType_1('Credit Card')
        $this.CHECK = [TenderType]::new().jinit_TenderType_1('Check')
        $this.ACH = [TenderType]::new().jinit_TenderType_1('Ach')
    }

    [object] jinit_TenderTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TenderTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TenderTypeFactory]::instance
        return $null
    }
}


