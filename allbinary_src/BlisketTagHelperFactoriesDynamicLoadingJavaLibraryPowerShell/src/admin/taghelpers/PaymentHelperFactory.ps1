# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.PaymentHelper'
    static [object] $FACTORYNAME = 'PaymentHelperFactory'

    [void] initFields_PaymentHelperFactory() {
    }
    [object] jinit_PaymentHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([PaymentHelperFactory]::FACTORYNAME, [PaymentHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


