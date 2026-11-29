# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.InventoryHelper'
    static [object] $FACTORYNAME = 'InventoryHelperFactory'

    [void] initFields_InventoryHelperFactory() {
    }
    [object] jinit_InventoryHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([InventoryHelperFactory]::FACTORYNAME, [InventoryHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


