# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.AdminConfigurationHelper'
    static [object] $FACTORYNAME = 'AdminConfigurationHelperFactory'

    [void] initFields_AdminConfigurationHelperFactory() {
    }
    [object] jinit_AdminConfigurationHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdminConfigurationHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([AdminConfigurationHelperFactory]::FACTORYNAME, [AdminConfigurationHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


