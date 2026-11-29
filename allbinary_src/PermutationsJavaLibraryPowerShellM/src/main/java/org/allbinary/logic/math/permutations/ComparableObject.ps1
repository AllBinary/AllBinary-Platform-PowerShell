# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

class ComparableObject : JObject {
    static [string] $jinterfaces = ' Comparable '

    [void] initFields_ComparableObject() {
    }

    [object] jinit_ComparableObject_0() {
        $this.jinit_JObject_0()
        $this.initFields_ComparableObject()
        return $this
    }
    [object] compareTo_1($anyType) {
        if (([TsUtil]::getInstance_0().hashCode_1($this) -lt [TsUtil]::getInstance_0().hashCode_1($anyType))) {
            return [JR]::i32(-1)
        } elseif (([TsUtil]::getInstance_0().hashCode_1($this) -gt [TsUtil]::getInstance_0().hashCode_1($anyType))) {
            return 1
        }
        return 0
        return $null
    }
}


