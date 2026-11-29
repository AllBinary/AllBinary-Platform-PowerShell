# Generated Code Do Not Modify
# package org.allbinary

class TsUtil : JObject {
    static [object] $instance = $null

    static TsUtil() {
        [TsUtil]::instance = [TsUtil]::new().jinit_TsUtil_0()
    }

    [void] initFields_TsUtil() {
    }

    [object] jinit_TsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [TsUtil]::instance
        return $null
    }
    [object] hashCode_1($anyType) {
        return $anyType.hashCode_0()
        return $null
    }
    [void] waitFor_2($any, $timeoutMillis) {
        $anyType = $any
        $anyType.wait_1($timeoutMillis)
    }
    [object] getRecord_2($anyType, $recordId) {
        return [sbyte[]]::new(0)
        return $null
    }
    [object] compareTo_2($a, $b) {
        return $a.compareTo_1($b)
        return $null
    }
    [object] equalIgnoreCase_2($a, $b) {
        return $a.equalsIgnoreCase_1($b)
        return $null
    }
    [object] equalsNotstring_2($anyType, $object2) {
        return $anyType.equals_1($object2)
        return $null
    }
    [object] toNumberFromChar_1($value) {
        return $value
        return $null
    }
    [object] toNumber_1($value) {
        return $value
        return $null
    }
    [object] getByteArray_1($string) {
        return $string.getBytes_0()
        return $null
    }
    [object] isItemListener_1($owner) {
        return $false
        return $null
    }
    [void] printAvailableMethods_1($anyType) {
    }
    [void] gc_0() {
        [JSystem]::gc_0()
    }
}


