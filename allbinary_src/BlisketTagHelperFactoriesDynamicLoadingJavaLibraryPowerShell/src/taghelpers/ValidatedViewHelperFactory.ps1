# Generated Code Do Not Modify
# package taghelpers

class ValidatedViewHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'taghelpers.ValidationViewHelper'
    static [object] $FACTORYNAME = 'taghelpers.ValidationViewHelperFactory'

    [void] initFields_ValidatedViewHelperFactory() {
    }
    [object] jinit_ValidatedViewHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ValidatedViewHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([ValidatedViewHelperFactory]::FACTORYNAME, [ValidatedViewHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


