# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfigurationSingleton : JObject {
    [object] $list = $null
    [object] $hashtable = $null
    static [object] $SINGLETON = $null

    static GameConfigurationSingleton() {
        [GameConfigurationSingleton]::SINGLETON = [GameConfigurationSingleton]::new().jinit_GameConfigurationSingleton_0()
    }

    [void] initFields_GameConfigurationSingleton() {
    }
    static [object] getInstance_0() {
        return [GameConfigurationSingleton]::SINGLETON
        return $null
    }
    [object] jinit_GameConfigurationSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameConfigurationSingleton()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        return $this
    }
    [object] getInstanceByName_1($name) {
        return $this.hashtable.get_1($name)
        return $null
    }
    [object] getOptionsBasicArrayList_0() {
        return $this.list
        return $null
    }
    [void] add_1($gameConfiguration) {
        $this.list.add_1($gameConfiguration)
    }
    [object] getHashtable_0() {
        return $this.hashtable
        return $null
    }
}


