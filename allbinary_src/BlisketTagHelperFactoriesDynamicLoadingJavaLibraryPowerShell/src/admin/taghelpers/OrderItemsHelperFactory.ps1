# Generated Code Do Not Modify
# package admin.taghelpers

class OrderItemsHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.OrderItemsHelper'
    static [object] $FACTORYNAME = 'OrderItemsHelperFactory'

    [void] initFields_OrderItemsHelperFactory() {
    }
    [object] jinit_OrderItemsHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([OrderItemsHelperFactory]::FACTORYNAME, [OrderItemsHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


