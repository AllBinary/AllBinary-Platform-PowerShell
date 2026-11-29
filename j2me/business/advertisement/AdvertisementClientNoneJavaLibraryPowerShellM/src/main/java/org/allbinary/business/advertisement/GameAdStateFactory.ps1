# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class GameAdStateFactory : JObject {
    static [string] $jinterfaces = ' GameAdStateFactoryInterface '
    [object] $gameAdStateArray = $null
    [object] $gameAdState = $null
    static [object] $instance = $null

    static GameAdStateFactory() {
        [GameAdStateFactory]::instance = [GameAdStateFactory]::new().jinit_GameAdStateFactory_0()
    }

    [void] initFields_GameAdStateFactory() {
        $this.gameAdStateArray = [object[]]@(,([GameAdState]::new().jinit_GameAdState_1([AppNameLicensingAdConfiguration]::new().jinit_AppNameLicensingAdConfiguration_0())))
        $this.gameAdState = $this.gameAdStateArray[0]
    }

    [object] jinit_GameAdStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameAdStateFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameAdStateFactory]::instance
        return $null
    }
    [object] getCurrentInstance_0() {
        return $this.gameAdState
        return $null
    }
    [object] getInstanceForApp_1($softwareInformation) {
        $this.gameAdState = $this.gameAdStateArray[0]
        return $this.gameAdStateArray[0]
        return $null
    }
    [object] isEnabled_0() {
        return $false
        return $null
    }
}


