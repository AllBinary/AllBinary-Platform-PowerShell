# Generated Code Do Not Modify
# package admin.taghelpers

class BasicOptionItemsRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasicOptionItemsRequestHelper'
    static [object] $FACTORYNAME = 'BasicOptionItemsRequestHelperFactory'

    [void] initFields_BasicOptionItemsRequestHelperFactory() {
    }
    [object] jinit_BasicOptionItemsRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicOptionItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasicOptionItemsRequestHelperFactory]::FACTORYNAME, [BasicOptionItemsRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


