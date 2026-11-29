# Generated Code Do Not Modify
# package org.allbinary

class J2SEUtil : JObject {
    static [object] $instance = $null

    static J2SEUtil() {
        [J2SEUtil]::instance = [J2SEUtil]::new().jinit_J2SEUtil_0()
    }

    [void] initFields_J2SEUtil() {
    }

    [object] jinit_J2SEUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_J2SEUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [J2SEUtil]::instance
        return $null
    }
    [object] getHashMapAsArray_1($hashMap) {
        $objectArray = $hashMap.keySet_0().toArray_0()
        return $objectArray
        return $null
    }
    [object] getMapAsArray_1($map) {
        $objectArray = $map.keySet_0().toArray_0()
        return $objectArray
        return $null
    }
    [object] getSetAsArray_1($set) {
        $objectArray = $set.toArray_0()
        return $objectArray
        return $null
    }
}


