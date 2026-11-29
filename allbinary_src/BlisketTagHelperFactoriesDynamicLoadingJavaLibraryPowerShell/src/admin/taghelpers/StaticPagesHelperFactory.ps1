# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.StaticPagesHelper'
    static [object] $FACTORYNAME = 'StaticPagesHelperFactory'

    [void] initFields_StaticPagesHelperFactory() {
    }
    [object] jinit_StaticPagesHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StaticPagesHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([StaticPagesHelperFactory]::FACTORYNAME, [StaticPagesHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


