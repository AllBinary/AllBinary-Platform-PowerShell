# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class Feature : JObject {
    [object] $name = $null
    static [object] $hashtable = $null

    static Feature() {
        [Feature]::hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [void] initFields_Feature() {
    }
    [object] jinit_Feature_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_Feature()
        $this.name = $name_l
        [Feature]::add_2($name_l, $this)
        [ChangedGameFeatureListener]::getInstance_0().add_1($this)
        return $this
    }
    static [object] getInstance_1($name_l) {
        return [Feature]::hashtable.get_1($name_l)
        return $null
    }
    static [void] add_2($name_l, $gameFeature) {
        [Feature]::hashtable.put_2($name_l, $gameFeature)
    }
    [object] toString_0() {
        return $this.getName_0()
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


