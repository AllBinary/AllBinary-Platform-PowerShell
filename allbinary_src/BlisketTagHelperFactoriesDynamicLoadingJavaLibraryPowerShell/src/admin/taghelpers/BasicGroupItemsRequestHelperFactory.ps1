# Generated Code Do Not Modify
# package admin.taghelpers

class BasicGroupItemsRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasicGroupItemsRequestHelper'
    static [object] $FACTORYNAME = 'BasicGroupItemsRequestHelperFactory'

    [void] initFields_BasicGroupItemsRequestHelperFactory() {
    }
    [object] jinit_BasicGroupItemsRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGroupItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasicGroupItemsRequestHelperFactory]::FACTORYNAME, [BasicGroupItemsRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


