# Generated Code Do Not Modify
# package admin.tags

class PaymentTransactionTag : TableTag {

    [void] initFields_PaymentTransactionTag() {
    }
    [object] jinit_PaymentTransactionTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_PaymentTransactionTag()
        $this.setTagHelperFactory_1([PaymentTransactionHelperFactory]::new().jinit_PaymentTransactionHelperFactory_0())
        $this.setTagRequestHelperFactory_1([PaymentTransactionHelperFactory]::new().jinit_PaymentTransactionHelperFactory_0())
        return $this
    }
}


