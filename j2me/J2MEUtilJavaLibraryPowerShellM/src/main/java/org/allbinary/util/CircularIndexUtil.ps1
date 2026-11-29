# Generated Code Do Not Modify
# package org.allbinary.util

class CircularIndexUtil : JObject {
    [object] $index = 0
    [object] $lastIndex = 0
    [object] $size = 0
    static [object] $NULL_CIRCULAR_INDEX_UTIL = $null

    static CircularIndexUtil() {
        [CircularIndexUtil]::NULL_CIRCULAR_INDEX_UTIL = [CircularIndexUtil]::new().jinit_CircularIndexUtil_2(0, 0)
    }

    [void] initFields_CircularIndexUtil() {
        $this.index = 0
        $this.lastIndex = 0
        $this.size = 0
    }
    [object] jinit_CircularIndexUtil_2($index_l, $size_l) {
        $this.jinit_JObject_0()
        $this.initFields_CircularIndexUtil()
        $this.setSize_1($size_l)
        $this.setIndex_1($index_l)
        return $this
    }
    [object] next_0() {
        if (($this.index -ge $this.lastIndex)) {
            $this.index = 0
        } else {
            $this.index++
        }
        return $this.index
        return $null
    }
    [object] previous_0() {
        if (($this.index -lt 1)) {
            $this.index = $this.lastIndex
        } else {
            $this.index--
        }
        return $this.index
        return $null
    }
    [void] setIndex_1($index_l) {
        if (($index_l -gt $this.lastIndex)) {
            return
        }
        $this.index = $index_l
    }
    [object] getIndex_0() {
        return $this.index
        return $null
    }
    static [object] createInstance_1($max) {
        return [CircularIndexUtil]::new().jinit_CircularIndexUtil_2(0, $max)
        return $null
    }
    static [object] createInstanceAt_2($index_l, $max) {
        return [CircularIndexUtil]::new().jinit_CircularIndexUtil_2($index_l, $max)
        return $null
    }
    [void] setSize_1($size_l) {
        $this.size = $size_l
        $this.lastIndex = [JR]::i32($size_l - 1)
        $this.index = 0
    }
    [object] getSize_0() {
        return $this.size
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().INDEX_LABEL).appendint_1($this.index).append_1('lastIndex: ').appendint_1($this.lastIndex).append_1('size: ').appendint_1($this.size).toString_0()
        return $null
    }
}


