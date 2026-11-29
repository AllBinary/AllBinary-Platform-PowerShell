# Generated Code Do Not Modify
# package taghelpers

class ViewHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'taghelpers.ViewHelper'
    static [object] $FACTORYNAME = 'taghelpers.ViewHelperFactory'

    [void] initFields_ViewHelperFactory() {
    }
    [object] jinit_ViewHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ViewHelperFactory()
        return $this
    }
    [object] getInstance_2($propertiesHashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([ViewHelperFactory]::FACTORYNAME, [ViewHelperFactory]::CLASSNAME, $propertiesHashMap, $pageContext)
        return $null
    }
}


