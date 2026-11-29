# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.StoreFrontHelper'
    static [object] $FACTORYNAME = 'StoreFrontHelperFactory'

    [void] initFields_StoreFrontHelperFactory() {
    }
    [object] jinit_StoreFrontHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([StoreFrontHelperFactory]::FACTORYNAME, [StoreFrontHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


