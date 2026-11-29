# Generated Code Do Not Modify
# package admin.taghelpers

class CategoryHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.CategoryHelper'
    static [object] $FACTORYNAME = 'CategoryHelperFactory'

    [void] initFields_CategoryHelperFactory() {
    }
    [object] jinit_CategoryHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([CategoryHelperFactory]::FACTORYNAME, [CategoryHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


