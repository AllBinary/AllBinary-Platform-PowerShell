# Generated Code Do Not Modify
# package views.generic.inventory

class InventorySearchLoopInfo : JObject {
    [object] $lastPage = 0
    [object] $currentPage = 0
    [object] $numberOfResultsOnCurrentPage = 0
    [object] $numberOfResults = 0
    [object] $CURRENT = $null
    [object] $NUM = $null
    [object] $LAST = $null

    [void] initFields_InventorySearchLoopInfo() {
        $this.lastPage = [JR]::i32(-1)
        $this.currentPage = [JR]::i32(-1)
        $this.numberOfResultsOnCurrentPage = 0
        $this.numberOfResults = 0
        $this.CURRENT = 'current: '
        $this.NUM = ' num: '
        $this.LAST = ' last: '
    }

    [object] jinit_InventorySearchLoopInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventorySearchLoopInfo()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.CURRENT)
        $stringBuffer.appendint_1($this.currentPage)
        $stringBuffer.append_1($this.NUM)
        $stringBuffer.appendint_1($this.numberOfResults)
        $stringBuffer.append_1($this.LAST)
        $stringBuffer.appendint_1($this.lastPage)
        return $stringBuffer.toString_0()
        return $null
    }
}


