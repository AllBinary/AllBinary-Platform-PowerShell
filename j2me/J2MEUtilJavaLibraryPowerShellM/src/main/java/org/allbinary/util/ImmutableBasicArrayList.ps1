# Generated Code Do Not Modify
# package org.allbinary.util

class ImmutableBasicArrayList : BasicArrayListS {
    [object] $name = $null

    [void] initFields_ImmutableBasicArrayList() {
    }
    [object] jinit_ImmutableBasicArrayList_2($name_l, $size_l) {
        $this.jinit_BasicArrayListS_1($size_l)
        $this.initFields_ImmutableBasicArrayList()
        $this.name = $name_l
        return $this
    }
    [object] add_1($e) {
        [ForcedLogUtil]::log_2($this.name, $this)
        return $true
        return $null
    }
    [void] addAt_2($index, $element) {
        [ForcedLogUtil]::log_2($this.name, $this)
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


