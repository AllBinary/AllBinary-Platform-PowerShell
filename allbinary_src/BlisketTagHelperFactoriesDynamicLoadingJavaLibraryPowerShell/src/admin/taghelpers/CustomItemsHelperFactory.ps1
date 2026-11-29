# Generated Code Do Not Modify
# package admin.taghelpers

class CustomItemsHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.CustomItemsHelper'
    static [object] $FACTORYNAME = 'CustomItemselperFactory'

    [void] initFields_CustomItemsHelperFactory() {
    }
    [object] jinit_CustomItemsHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([CustomItemsHelperFactory]::FACTORYNAME, [CustomItemsHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


