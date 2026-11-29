# Generated Code Do Not Modify
# package org.allbinary.util

class BasicArrayListS : BasicArrayList {

    [void] initFields_BasicArrayListS() {
    }
    [object] jinit_BasicArrayListS_1($size_l) {
        $this.jinit_BasicArrayList_1([NullUtil]::getInstance_0().NULL_OBJECT_ARRAY)
        $this.initFields_BasicArrayListS()
        if (($size_l -lt 0)) {
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_1([StringMaker]::new().jinit_StringMaker_0().append_1('Init Size Exception: ').appendint_1($size_l).toString_0()))
        }
        $this.objectArray = [object[]]::new($size_l)
        return $this
    }
}


