# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store

class ThirdPartyStoreFactory : JObject {
    static [object] $instance = $null

    static ThirdPartyStoreFactory() {
        [ThirdPartyStoreFactory]::instance = [NoThirdPartyStore]::new().jinit_NoThirdPartyStore_0()
    }

    [void] initFields_ThirdPartyStoreFactory() {
    }
    static [object] getInstance_0() {
        return [ThirdPartyStoreFactory]::instance
        return $null
    }
    [object] jinit_ThirdPartyStoreFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThirdPartyStoreFactory()
        return $this
    }
}


