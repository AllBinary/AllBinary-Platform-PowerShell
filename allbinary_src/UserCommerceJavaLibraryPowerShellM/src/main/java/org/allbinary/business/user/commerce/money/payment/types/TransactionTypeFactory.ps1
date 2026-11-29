# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class TransactionTypeFactory : JObject {
    [object] $SALE = $null
    [object] $CREDIT = $null
    [object] $AUTHORIZATION = $null
    [object] $DELAYEDCAPTURE = $null
    [object] $VOID = $null
    [object] $INQUIRY = $null
    static [object] $instance = $null

    static TransactionTypeFactory() {
        [TransactionTypeFactory]::instance = [TransactionTypeFactory]::new().jinit_TransactionTypeFactory_0()
    }

    [void] initFields_TransactionTypeFactory() {
        $this.SALE = [TransactionType]::new().jinit_TransactionType_1('Sale')
        $this.CREDIT = [TransactionType]::new().jinit_TransactionType_1('Credit')
        $this.AUTHORIZATION = [TransactionType]::new().jinit_TransactionType_1('Authorization')
        $this.DELAYEDCAPTURE = [TransactionType]::new().jinit_TransactionType_1('Delayed Capture')
        $this.VOID = [TransactionType]::new().jinit_TransactionType_1('Void')
        $this.INQUIRY = [TransactionType]::new().jinit_TransactionType_1('Inquiry')
    }

    [object] jinit_TransactionTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransactionTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TransactionTypeFactory]::instance
        return $null
    }
}


