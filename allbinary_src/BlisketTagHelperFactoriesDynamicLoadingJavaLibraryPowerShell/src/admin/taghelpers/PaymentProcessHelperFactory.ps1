# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentProcessHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.PaymentProcessHelper'
    static [object] $FACTORYNAME = 'PaymentProcessFactory'

    [void] initFields_PaymentProcessHelperFactory() {
    }
    [object] jinit_PaymentProcessHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentProcessHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([PaymentProcessHelperFactory]::FACTORYNAME, [PaymentProcessHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


