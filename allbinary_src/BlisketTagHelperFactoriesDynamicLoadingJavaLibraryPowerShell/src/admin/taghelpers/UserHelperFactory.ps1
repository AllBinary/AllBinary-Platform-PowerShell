# Generated Code Do Not Modify
# package admin.taghelpers

class UserHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.UserHelper'
    static [object] $FACTORYNAME = 'UserHelperFactory'

    [void] initFields_UserHelperFactory() {
    }
    [object] jinit_UserHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([UserHelperFactory]::FACTORYNAME, [UserHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


