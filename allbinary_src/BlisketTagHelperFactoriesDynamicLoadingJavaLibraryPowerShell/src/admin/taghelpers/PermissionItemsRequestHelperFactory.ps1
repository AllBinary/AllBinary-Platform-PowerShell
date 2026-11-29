# Generated Code Do Not Modify
# package admin.taghelpers

class PermissionItemsRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.PermissionItemsRequestHelper'
    static [object] $FACTORYNAME = 'PermissionItemsRequestHelperFactory'

    [void] initFields_PermissionItemsRequestHelperFactory() {
    }
    [object] jinit_PermissionItemsRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PermissionItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([PermissionItemsRequestHelperFactory]::FACTORYNAME, [PermissionItemsRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


