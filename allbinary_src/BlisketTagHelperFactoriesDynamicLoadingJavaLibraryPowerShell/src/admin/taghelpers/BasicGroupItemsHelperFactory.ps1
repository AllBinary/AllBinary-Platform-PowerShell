# Generated Code Do Not Modify
# package admin.taghelpers

class BasicGroupItemsHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasicGroupItemsHelper'
    static [object] $FACTORYNAME = 'BasicGroupItemsHelperFactory'

    [void] initFields_BasicGroupItemsHelperFactory() {
    }
    [object] jinit_BasicGroupItemsHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGroupItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasicGroupItemsHelperFactory]::FACTORYNAME, [BasicGroupItemsHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


