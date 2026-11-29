# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColorArrayIndexer : JObject {
    [object] $basicColorArray = $null
    [object] $circularIndexUtil = $null

    [void] initFields_BasicColorArrayIndexer() {
    }
    [object] jinit_BasicColorArrayIndexer_1($basicColorArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicColorArrayIndexer()
        $this.basicColorArray = $basicColorArray_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.basicColorArray.Length)
        return $this
    }
    [void] next_0() {
        $this.circularIndexUtil.next_0()
    }
    [object] get_0() {
        return $this.basicColorArray[$this.circularIndexUtil.getIndex_0()]
        return $null
    }
    [object] getBasicColorArray_0() {
        return $this.basicColorArray
        return $null
    }
}


