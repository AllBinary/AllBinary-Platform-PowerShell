# Generated Code Do Not Modify
# package org.allbinary.business.user.modules

class UserFactory : JObject {
    static [string] $jinterfaces = ' UserFactoryInterface '

    [void] initFields_UserFactory() {
    }
    [object] jinit_UserFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserFactory()
        return $this
    }
    [object] getInstance_1($hashMap) {
        return [User]::new().jinit_User_1($hashMap)
        return $null
    }
}


