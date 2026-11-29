# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class BaseCircularPool : JObject {
    [object] $circularIndexUtil = $null
    [object] $OBJECT_ARRAY = $null

    [void] initFields_BaseCircularPool() {
        $this.circularIndexUtil = [CircularIndexUtil]::NULL_CIRCULAR_INDEX_UTIL
        $this.OBJECT_ARRAY = [NullUtil]::getInstance_0().NULL_OBJECT_ARRAY
    }

    [object] jinit_BaseCircularPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseCircularPool()
        return $this
    }
    [object] getNextInstance_0() {
        $anyType = $this.OBJECT_ARRAY[$this.circularIndexUtil.getIndex_0()]
        $this.circularIndexUtil.next_0()
        return $anyType
        return $null
    }
    [void] init_1($allBinaryObjectFactoryInterface) {
        $this.circularIndexUtil.setIndex_1(0)
        $size = $this.circularIndexUtil.getSize_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.OBJECT_ARRAY[$index] = $allBinaryObjectFactoryInterface.getInstance_0()
        }
    }
    [object] getInstance_1($index) {
        return $this.OBJECT_ARRAY[$index]
        return $null
    }
}


