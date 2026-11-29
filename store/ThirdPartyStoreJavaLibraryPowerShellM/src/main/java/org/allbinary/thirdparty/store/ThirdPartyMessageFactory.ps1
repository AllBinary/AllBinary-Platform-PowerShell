# Generated Code Do Not Modify
# package org.allbinary.thirdparty.store

class ThirdPartyMessageFactory : JObject {
    [object] $AUTHORIZED = $null
    [object] $NOT_AUTHORIZED = $null
    [object] $LINKAGE_ERROR = $null
    static [object] $instance = $null

    static ThirdPartyMessageFactory() {
        [ThirdPartyMessageFactory]::instance = [ThirdPartyMessageFactory]::new().jinit_ThirdPartyMessageFactory_0()
    }

    [void] initFields_ThirdPartyMessageFactory() {
        $this.AUTHORIZED = 'Authorized'
        $this.NOT_AUTHORIZED = 'Not Authorized'
        $this.LINKAGE_ERROR = 'Linkage Error'
    }

    [object] jinit_ThirdPartyMessageFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThirdPartyMessageFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ThirdPartyMessageFactory]::instance
        return $null
    }
}


