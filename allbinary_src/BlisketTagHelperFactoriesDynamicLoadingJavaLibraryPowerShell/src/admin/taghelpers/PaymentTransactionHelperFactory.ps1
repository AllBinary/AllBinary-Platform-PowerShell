# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentTransactionHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.PaymentTransactionHelper'
    static [object] $FACTORYNAME = 'PaymentTransactionFactory'

    [void] initFields_PaymentTransactionHelperFactory() {
    }
    [object] jinit_PaymentTransactionHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentTransactionHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([PaymentTransactionHelperFactory]::FACTORYNAME, [PaymentTransactionHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


