# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class GenericConfigData : JObject {
    static [object] $RELATIVE_PATH = './'
    static [object] $CONFIG_PATH = 'modules/configs/'
    static [object] $MODULE_RELATIVE_PATH = $null
    static [object] $GAME_MODULE_RELATIVE_PATH = $null
    static [object] $MMO_GAME_MODULE_RELATIVE_PATH = $null
    static [object] $FREE_MMO_GAME_MODULE_RELATIVE_PATH = 'free/'

    static GenericConfigData() {
        [GenericConfigData]::MODULE_RELATIVE_PATH = (([GenericConfigData]::RELATIVE_PATH + [GenericConfigData]::CONFIG_PATH) + 'allbinary/input/automation/module/')
        [GenericConfigData]::GAME_MODULE_RELATIVE_PATH = ([GenericConfigData]::MODULE_RELATIVE_PATH + 'game/')
        [GenericConfigData]::MMO_GAME_MODULE_RELATIVE_PATH = ([GenericConfigData]::GAME_MODULE_RELATIVE_PATH + 'mmog/')
    }

    [void] initFields_GenericConfigData() {
    }
    [object] jinit_GenericConfigData_0() {
        $this.jinit_JObject_0()
        $this.initFields_GenericConfigData()
        return $this
    }
}


