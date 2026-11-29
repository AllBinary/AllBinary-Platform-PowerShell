# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LevelLayersFinder : JObject {
    [object] $enumerationUtil = $null
    static [object] $instance = $null

    static LevelLayersFinder() {
        [LevelLayersFinder]::instance = [LevelLayersFinder]::new().jinit_LevelLayersFinder_0()
    }

    [void] initFields_LevelLayersFinder() {
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
    }

    [object] jinit_LevelLayersFinder_0() {
        $this.jinit_JObject_0()
        $this.initFields_LevelLayersFinder()
        return $this
    }
    static [object] getInstance_0() {
        return [LevelLayersFinder]::instance
        return $null
    }
    [object] get_1($hashtable) {
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $enumeration = $hashtable.keys_0()
        $layerHashtableCanBeNull = $null
        $integerCanBeNull = $null
        $cachedIntegerCanBeNull = $null
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $layerHashtableCanBeNull = $hashtable.get_1($this.enumerationUtil.nextElement_1($enumeration))
            $integerCanBeNull = $layerHashtableCanBeNull.get_1([Layer]::ID)
            $cachedIntegerCanBeNull = $smallIntegerSingletonFactory.getAt_1($integerCanBeNull.intValue_0())
            if ((-not $list.contains_1($cachedIntegerCanBeNull))) {
                $list.add_1($cachedIntegerCanBeNull)
            }
        }
        return $list
        return $null
    }
}


