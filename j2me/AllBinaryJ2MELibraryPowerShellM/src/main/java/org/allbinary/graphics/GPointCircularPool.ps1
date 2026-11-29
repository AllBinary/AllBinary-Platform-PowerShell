# Generated Code Do Not Modify
# package org.allbinary.graphics

class GPointCircularPool : BaseCircularPool {

    [void] initFields_GPointCircularPool() {
    }
    [object] jinit_GPointCircularPool_1($size) {
        $this.jinit_BaseCircularPool_0()
        $this.initFields_GPointCircularPool()
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($size)
        $this.OBJECT_ARRAY = [object[]]::new($size)
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $this.OBJECT_ARRAY[$index] = [CustomGPoint]::getInstance3_2(0, 0)
        }
        return $this
    }
}


