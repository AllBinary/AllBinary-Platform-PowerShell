# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.QuoteHelper'
    static [object] $FACTORYNAME = 'QuoteHelperFactory'

    [void] initFields_QuoteHelperFactory() {
    }
    [object] jinit_QuoteHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_QuoteHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([QuoteHelperFactory]::FACTORYNAME, [QuoteHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


