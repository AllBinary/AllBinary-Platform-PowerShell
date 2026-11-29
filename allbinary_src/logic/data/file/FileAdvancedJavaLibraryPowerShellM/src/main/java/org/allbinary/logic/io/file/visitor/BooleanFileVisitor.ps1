# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor

class BooleanFileVisitor : JObject {
    static [string] $jinterfaces = ' VisitorInterface '
    [object] $commonStrings = $null
    [object] $filterStringBasicArrayList = $null

    [void] initFields_BooleanFileVisitor() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_BooleanFileVisitor_1($filterStringBasicArrayList_l) {
        $this.jinit_JObject_0()
        $this.initFields_BooleanFileVisitor()
        $this.setFilterStringBasicArrayList_1($filterStringBasicArrayList_l)
        [PreLogUtil]::put_3(('Filter BasicArrayList: ' + $this.getFilterStringBasicArrayList_0().toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] visit_1([object]$anyType) {
        return $this.visit_1($anyType)
        return $null
    }
    [object] visit_1([object]$file) {
        $list = $this.getFilterStringBasicArrayList_0()
        $size = $list.size_0()
        $nextFileFilterString = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextFileFilterString = $list.get_1($index)
            if ($this.visit_2($file, $nextFileFilterString).booleanValue_0()) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getFilterStringBasicArrayList_0() {
        return $this.filterStringBasicArrayList
        return $null
    }
    [void] setFilterStringBasicArrayList_1($filterStringBasicArrayList_l) {
        $this.filterStringBasicArrayList = $filterStringBasicArrayList_l
    }
    [object] visit_2($file, $fileNameString) {
        return $false
        return $null
    }
}


