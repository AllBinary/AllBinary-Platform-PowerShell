# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class LicenseLoadingTypeFactory : JObject {
    [object] $INITIAL_LOADING = $null
    [object] $GAME_START = $null
    [object] $LOGIN = $null
    [object] $OTHER = $null
    static [object] $instance = $null

    static LicenseLoadingTypeFactory() {
        [LicenseLoadingTypeFactory]::instance = [LicenseLoadingTypeFactory]::new().jinit_LicenseLoadingTypeFactory_0()
    }

    [void] initFields_LicenseLoadingTypeFactory() {
        $this.INITIAL_LOADING = [LicenseLoadingType]::new().jinit_LicenseLoadingType_1('Initial Loading')
        $this.GAME_START = [LicenseLoadingType]::new().jinit_LicenseLoadingType_1('Game Start')
        $this.LOGIN = [LicenseLoadingType]::new().jinit_LicenseLoadingType_1('Login')
        $this.OTHER = [LicenseLoadingType]::new().jinit_LicenseLoadingType_1('Other/Usually The First Non Demo Level')
    }

    [object] jinit_LicenseLoadingTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseLoadingTypeFactory()
        return $this
    }
    static [object] getIntance_0() {
        return [LicenseLoadingTypeFactory]::instance
        return $null
    }
}


