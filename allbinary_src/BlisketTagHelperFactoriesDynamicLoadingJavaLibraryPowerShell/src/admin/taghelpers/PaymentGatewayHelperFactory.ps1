# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentGatewayHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.PaymentGatewayHelper'
    static [object] $FACTORYNAME = 'PaymentGatewayFactory'

    [void] initFields_PaymentGatewayHelperFactory() {
    }
    [object] jinit_PaymentGatewayHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaymentGatewayHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([PaymentGatewayHelperFactory]::FACTORYNAME, [PaymentGatewayHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


