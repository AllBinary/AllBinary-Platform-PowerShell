# Generated Code Do Not Modify
# package org.allbinary.util

class EnumerationUtil : JObject {
    static [object] $instance = $null

    static EnumerationUtil() {
        [EnumerationUtil]::instance = [EnumerationUtil]::new().jinit_EnumerationUtil_0()
    }

    [void] initFields_EnumerationUtil() {
    }

    [object] jinit_EnumerationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_EnumerationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [EnumerationUtil]::instance
        return $null
    }
    [object] hasMoreElements_1($enumeration) {
        return $enumeration.hasMoreElements_0()
        return $null
    }
    [object] nextElement_1($enumeration) {
        return $enumeration.nextElement_0()
        return $null
    }
    [object] getAsArray_1($enumeration) {
        $basicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        while ($this.hasMoreElements_1($enumeration)) {
            $basicArrayList.add_1($this.nextElement_1($enumeration))
        }
        return $basicArrayList.toArray_0()
        return $null
    }
}


