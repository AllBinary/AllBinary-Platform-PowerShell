# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.StaticPagesRequestHelper'
    static [object] $FACTORYNAME = 'StaticPagesRequestHelperFactory'

    [void] initFields_StaticPagesRequestHelperFactory() {
    }
    [object] jinit_StaticPagesRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StaticPagesRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([StaticPagesRequestHelperFactory]::FACTORYNAME, [StaticPagesRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


