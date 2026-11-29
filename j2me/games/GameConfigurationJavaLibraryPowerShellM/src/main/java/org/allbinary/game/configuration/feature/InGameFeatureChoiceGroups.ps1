# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class InGameFeatureChoiceGroups : JObject {
    [object] $hashtable = $null
    static [object] $gameFeatureChoiceGroupsExclusive = $null
    static [object] $gameFeatureChoiceGroupsMultiple = $null

    static InGameFeatureChoiceGroups() {
        [InGameFeatureChoiceGroups]::gameFeatureChoiceGroupsExclusive = [InGameFeatureChoiceGroups]::new().jinit_InGameFeatureChoiceGroups_0()
        [InGameFeatureChoiceGroups]::gameFeatureChoiceGroupsMultiple = [InGameFeatureChoiceGroups]::new().jinit_InGameFeatureChoiceGroups_0()
    }

    [void] initFields_InGameFeatureChoiceGroups() {
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    [object] jinit_InGameFeatureChoiceGroups_0() {
        $this.jinit_JObject_0()
        $this.initFields_InGameFeatureChoiceGroups()
        return $this
    }
    static [object] getExclusiveInstance_0() {
        return [InGameFeatureChoiceGroups]::gameFeatureChoiceGroupsExclusive
        return $null
    }
    static [object] getMultipleInstance_0() {
        return [InGameFeatureChoiceGroups]::gameFeatureChoiceGroupsMultiple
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


