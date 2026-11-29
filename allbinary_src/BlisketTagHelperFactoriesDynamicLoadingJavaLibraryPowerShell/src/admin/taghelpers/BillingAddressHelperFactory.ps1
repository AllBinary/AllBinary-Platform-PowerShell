# Generated Code Do Not Modify
# package admin.taghelpers

class BillingAddressHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BillingAddressHelper'
    static [object] $FACTORYNAME = 'BillingAddressHelperFactory'

    [void] initFields_BillingAddressHelperFactory() {
    }
    [object] jinit_BillingAddressHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BillingAddressHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BillingAddressHelperFactory]::FACTORYNAME, [BillingAddressHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


