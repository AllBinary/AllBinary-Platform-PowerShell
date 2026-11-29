# Generated Code Do Not Modify
# package org.allbinary.logic.util.event

class AllBinaryEventObject : JObject {
    [object] $source = $null
    static [object] $NULL_EVENT = $null

    static AllBinaryEventObject() {
        [AllBinaryEventObject]::NULL_EVENT = [AllBinaryEventObject]::new().jinit_AllBinaryEventObject_1([NullUtil]::getInstance_0().NULL_OBJECT)
    }

    [void] initFields_AllBinaryEventObject() {
    }
    [object] jinit_AllBinaryEventObject_1($anyType) {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryEventObject()
        $this.source = $anyType
        return $this
    }
    [object] getSource_0() {
        return $this.source
        return $null
    }
    [void] setSource_1($source_l) {
        $this.source = $source_l
    }
}


