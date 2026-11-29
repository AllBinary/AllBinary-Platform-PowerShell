# Generated Code Do Not Modify
# package org.allbinary.logic

class StdUtil : JObject {
    [object] $EMPTY_VECTOR = $null
    [object] $NULL_TABLE = $null
    [object] $NULL_MAP = $null
    static [object] $instance = $null

    static StdUtil() {
        [StdUtil]::instance = [StdUtil]::new().jinit_StdUtil_0()
    }

    [void] initFields_StdUtil() {
        $this.EMPTY_VECTOR = $this.createVector_0()
        $this.NULL_TABLE = $this.createHashtable_0()
        $this.NULL_MAP = $this.createHashMap_0()
    }

    [object] jinit_StdUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StdUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [StdUtil]::instance
        return $null
    }
    [object] createStack_0() {
        return [ABStack]::new().jinit_ABStack_0()
        return $null
    }
    [object] createVector_0() {
        return [ABVector]::new().jinit_ABVector_0()
        return $null
    }
    [object] createHashtable_0() {
        return [ABHashtable]::new().jinit_ABHashtable_0()
        return $null
    }
    [object] createHashMap_0() {
        return [ABHashMap]::new().jinit_ABHashMap_0()
        return $null
    }
}


