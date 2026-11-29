# Generated Code Do Not Modify
# package org.allbinary.logic.util.queue

class BasicQueue : JObject {
    [object] $queueVector = $null

    [void] initFields_BasicQueue() {
        $this.queueVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_BasicQueue_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicQueue()
        return $this
    }
    [object] offer_1($anyType) {
        $this.queueVector.add_1($anyType)
        return $true
        return $null
    }
    [void] remove_1($anyType) {
        $this.queueVector.remove_1($anyType)
    }
    [object] removeLast_0() {
        $anyType = $this.queueVector.get_1([JR]::i32($this.queueVector.size_0() - 1))
        $this.queueVector.remove_1($anyType)
        return $anyType
        return $null
    }
}


