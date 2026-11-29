# Generated Code Do Not Modify
# package admin.taghelpers

class SpecialItemsHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.SpecialItemsHelper'
    static [object] $FACTORYNAME = 'SpecialItemsHelperFactory'

    [void] initFields_SpecialItemsHelperFactory() {
    }
    [object] jinit_SpecialItemsHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpecialItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([SpecialItemsHelperFactory]::FACTORYNAME, [SpecialItemsHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


