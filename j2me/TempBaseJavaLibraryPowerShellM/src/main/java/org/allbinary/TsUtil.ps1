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
    [object] compareTo_2($a, $b) {
        return $a.compareTo_1($b)
        return $null
    }
}


