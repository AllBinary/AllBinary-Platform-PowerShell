# Generated Code Do Not Modify
# package admin.taghelpers

class BasicTextEmailHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.BasicTextEmailHelper'
    static [object] $FACTORYNAME = 'BasicTextEmailHelperFactory'

    [void] initFields_BasicTextEmailHelperFactory() {
    }
    [object] jinit_BasicTextEmailHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicTextEmailHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([BasicTextEmailHelperFactory]::FACTORYNAME, [BasicTextEmailHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


