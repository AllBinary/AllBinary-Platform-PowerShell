# Generated Code Do Not Modify
# package org.allbinary.logic

class VectorUtil : JObject {
    static [object] $instance = $null

    static VectorUtil() {
        [VectorUtil]::instance = [VectorUtil]::new().jinit_VectorUtil_0()
    }

    [void] initFields_VectorUtil() {
    }

    [object] jinit_VectorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [VectorUtil]::instance
        return $null
    }
    [object] getSize_1($anyType) {
        $vector = $anyType
        return $vector.size_0()
        return $null
    }
    [object] elementAt_2($anyType, $index) {
        $vector = $anyType
        return $vector.elementAt_1($index)
        return $null
    }
}


