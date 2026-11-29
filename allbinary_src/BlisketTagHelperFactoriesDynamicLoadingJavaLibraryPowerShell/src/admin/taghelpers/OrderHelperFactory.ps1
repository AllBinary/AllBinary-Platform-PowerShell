# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.OrderHelper'
    static [object] $FACTORYNAME = 'OrderHelperFactory'

    [void] initFields_OrderHelperFactory() {
    }
    [object] jinit_OrderHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([OrderHelperFactory]::FACTORYNAME, [OrderHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


