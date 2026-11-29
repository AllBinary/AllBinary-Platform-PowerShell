# Generated Code Do Not Modify
# package admin.taghelpers

class BasketRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasketRequestHelper'
    static [object] $FACTORYNAME = 'BasketRequestHelperFactory'

    [void] initFields_BasketRequestHelperFactory() {
    }
    [object] jinit_BasketRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasketRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasketRequestHelperFactory]::FACTORYNAME, [BasketRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


