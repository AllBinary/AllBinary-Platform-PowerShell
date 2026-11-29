# Generated Code Do Not Modify
# package admin.taghelpers

class InitHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.InitHelper'
    static [object] $FACTORYNAME = 'InitHelperFactory'

    [void] initFields_InitHelperFactory() {
    }
    [object] jinit_InitHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([InitHelperFactory]::FACTORYNAME, [InitHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


