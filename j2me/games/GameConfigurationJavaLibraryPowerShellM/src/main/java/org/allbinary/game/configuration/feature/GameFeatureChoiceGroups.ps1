# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureChoiceGroups : JObject {
    [object] $hashtable = $null
    static [object] $gameFeatureChoiceGroupsExclusive = $null
    static [object] $gameFeatureChoiceGroupsMultiple = $null

    static GameFeatureChoiceGroups() {
        [GameFeatureChoiceGroups]::gameFeatureChoiceGroupsExclusive = [GameFeatureChoiceGroups]::new().jinit_GameFeatureChoiceGroups_0()
        [GameFeatureChoiceGroups]::gameFeatureChoiceGroupsMultiple = [GameFeatureChoiceGroups]::new().jinit_GameFeatureChoiceGroups_0()
    }

    [void] initFields_GameFeatureChoiceGroups() {
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    [object] jinit_GameFeatureChoiceGroups_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureChoiceGroups()
        return $this
    }
    static [object] getExclusiveInstance_0() {
        return [GameFeatureChoiceGroups]::gameFeatureChoiceGroupsExclusive
        return $null
    }
    static [object] getMultipleInstance_0() {
        return [GameFeatureChoiceGroups]::gameFeatureChoiceGroupsMultiple
        return $null
    }
    [object] get_0() {
        return $this.hashtable
        return $null
    }
    [void] add_2($name, $list) {
        $this.hashtable.put_2($name, $list)
    }
}


