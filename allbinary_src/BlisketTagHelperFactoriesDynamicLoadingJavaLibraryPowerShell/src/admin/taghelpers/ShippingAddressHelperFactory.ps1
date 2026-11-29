# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingAddressHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.ShippingAddressHelper'
    static [object] $FACTORYNAME = 'ShippingAddressHelperFactory'

    [void] initFields_ShippingAddressHelperFactory() {
    }
    [object] jinit_ShippingAddressHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShippingAddressHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([ShippingAddressHelperFactory]::FACTORYNAME, [ShippingAddressHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


