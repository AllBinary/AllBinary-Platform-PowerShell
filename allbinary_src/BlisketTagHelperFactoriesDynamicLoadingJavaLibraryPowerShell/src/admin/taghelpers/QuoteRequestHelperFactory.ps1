# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.QuoteRequestHelper'
    static [object] $FACTORYNAME = 'QuodeRequestHelperFactory'

    [void] initFields_QuoteRequestHelperFactory() {
    }
    [object] jinit_QuoteRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_QuoteRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([QuoteRequestHelperFactory]::FACTORYNAME, [QuoteRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


