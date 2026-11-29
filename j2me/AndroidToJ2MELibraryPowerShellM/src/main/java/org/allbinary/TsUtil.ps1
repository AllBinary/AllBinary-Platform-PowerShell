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
    [object] longBitsToDouble_1($bits) {
        return [JDouble]::longBitsToDouble_1($bits)
        return $null
    }
    [object] intBitsToFloat_1($bits) {
        return [JFloat]::intBitsToFloat_1($bits)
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
        $recordStore = $anyType
        $data = $null
        if ($true) {
            $data = [sbyte[]]::new($recordStore.getRecordSize_1($recordId))
            $recordStore.getRecord_3($recordId, $data, 0)
        }
        return $(if (($data.Length -lt 1)) { ,([NullUtil]::getInstance_0().NULL_BYTE_ARRAY) } else { ,($data) })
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
    [object] getClassClassLoader_1($anyType) {
        return [JR]::getClass($anyType).getClassLoader_0()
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
        if ([JR]::instanceOf($owner, [Form])) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] gc_0() {
        [JSystem]::gc_0()
    }
}


