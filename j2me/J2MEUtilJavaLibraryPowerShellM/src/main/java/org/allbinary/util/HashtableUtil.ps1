# Generated Code Do Not Modify
# package org.allbinary.util

class HashtableUtil : JObject {
    [object] $enumerationUtil = $null
    static [object] $instance = $null

    static HashtableUtil() {
        [HashtableUtil]::instance = [HashtableUtil]::new().jinit_HashtableUtil_0()
    }

    [void] initFields_HashtableUtil() {
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
    }

    [object] jinit_HashtableUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_HashtableUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [HashtableUtil]::instance
        return $null
    }
    [void] putAll_2($fromHashtable, $hashtable) {
        $enumeration = $fromHashtable.keys_0()
        $keyCanBeNull = $null
        $valueCanBeNull = $null
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $keyCanBeNull = $this.enumerationUtil.nextElement_1($enumeration)
            $valueCanBeNull = $hashtable.get_1($keyCanBeNull)
            if (([JR]::isNull($valueCanBeNull))) {
            } else {
                $hashtable.put_2($keyCanBeNull, $valueCanBeNull)
            }
        }
    }
    [object] getKeysAsArray_1($hashtable) {
        $objectArray = [object[]]::new($hashtable.size_0())
        $index = 0
        $enumeration = $hashtable.keys_0()
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $objectArray[($index++)] = $this.enumerationUtil.nextElement_1($enumeration)
        }
        return $objectArray
        return $null
    }
    [object] getKeysAsList_1($hashtable) {
        $list = [BasicArrayListS]::new().jinit_BasicArrayListS_1($hashtable.size_0())
        $enumeration = $hashtable.keys_0()
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $list.add_1($this.enumerationUtil.nextElement_1($enumeration))
        }
        return $list
        return $null
    }
}


