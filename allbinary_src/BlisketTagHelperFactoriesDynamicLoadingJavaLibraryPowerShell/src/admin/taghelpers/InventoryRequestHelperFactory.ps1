# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.InventoryRequestHelper'
    static [object] $FACTORYNAME = 'InventoryRequestHelperFactory'

    [void] initFields_InventoryRequestHelperFactory() {
    }
    [object] jinit_InventoryRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([InventoryRequestHelperFactory]::FACTORYNAME, [InventoryRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


