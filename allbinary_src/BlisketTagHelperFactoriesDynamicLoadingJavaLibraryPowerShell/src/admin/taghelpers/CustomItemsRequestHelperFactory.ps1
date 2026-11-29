# Generated Code Do Not Modify
# package admin.taghelpers

class CustomItemsRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.CustomItemsRequestHelper'
    static [object] $FACTORYNAME = 'CustomItemsRequestHelperFactory'

    [void] initFields_CustomItemsRequestHelperFactory() {
    }
    [object] jinit_CustomItemsRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([CustomItemsRequestHelperFactory]::FACTORYNAME, [CustomItemsRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


