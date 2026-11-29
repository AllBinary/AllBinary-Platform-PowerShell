# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.AuthenticationRequestHelper'
    static [object] $FACTORYNAME = 'AuthenticationRequestHelperFactory'

    [void] initFields_AuthenticationRequestHelperFactory() {
    }
    [object] jinit_AuthenticationRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AuthenticationRequestHelperFactory()
        return $this
    }
    [object] getInstance_2([object]$hashMap, [object]$pageContext) {
        return [HelperFactory]::getInstance_4([AuthenticationRequestHelperFactory]::FACTORYNAME, [AuthenticationRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
    [object] getInstance_2([object]$hashMap, [object]$httpServletRequest) {
        return [HelperFactory]::getInstance_4([AuthenticationRequestHelperFactory]::FACTORYNAME, [AuthenticationRequestHelperFactory]::CLASSNAME, $hashMap, $httpServletRequest)
        return $null
    }
}


