# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.ShippingHelper'
    static [object] $FACTORYNAME = 'ShippingHelperFactory'

    [void] initFields_ShippingHelperFactory() {
    }
    [object] jinit_ShippingHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShippingHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([ShippingHelperFactory]::FACTORYNAME, [ShippingHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


