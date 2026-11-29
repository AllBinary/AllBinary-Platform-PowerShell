# Generated Code Do Not Modify
# package admin.taghelpers

class BasketHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasketHelper'
    static [object] $FACTORYNAME = 'BasketHelperFactory'

    [void] initFields_BasketHelperFactory() {
    }
    [object] jinit_BasketHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasketHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasketHelperFactory]::FACTORYNAME, [BasketHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


