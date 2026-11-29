# Generated Code Do Not Modify
# package admin.taghelpers

class CategoryRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.CategoryRequestHelper'
    static [object] $FACTORYNAME = 'CategoryRequestHelperFactory'

    [void] initFields_CategoryRequestHelperFactory() {
    }
    [object] jinit_CategoryRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([CategoryRequestHelperFactory]::FACTORYNAME, [CategoryRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


