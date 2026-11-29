# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.AuthenticationHelper'
    static [object] $FACTORYNAME = 'AuthenticationHelperFactory'

    [void] initFields_AuthenticationHelperFactory() {
    }
    [object] jinit_AuthenticationHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AuthenticationHelperFactory()
        return $this
    }
    [object] getInstance_2([object]$hashMap, [object]$pageContext) {
        return [HelperFactory]::getInstance_4([AuthenticationHelperFactory]::FACTORYNAME, [AuthenticationHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
    [object] getInstance_2([object]$hashMap, [object]$httpServletRequest) {
        return [HelperFactory]::getInstance_4([AuthenticationHelperFactory]::FACTORYNAME, [AuthenticationHelperFactory]::CLASSNAME, $hashMap, $httpServletRequest)
        return $null
    }
}


