# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.AdminConfigurationRequestHelper'
    static [object] $FACTORYNAME = 'AdminConfigurationRequestHelperFactory'

    [void] initFields_AdminConfigurationRequestHelperFactory() {
    }
    [object] jinit_AdminConfigurationRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdminConfigurationRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([AdminConfigurationRequestHelperFactory]::FACTORYNAME, [AdminConfigurationRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


