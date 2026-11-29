# Generated Code Do Not Modify
# package org.allbinary.logic.util.event

class AllBinaryEventCircularPool : BaseCircularPool {

    [void] initFields_AllBinaryEventCircularPool() {
    }
    [object] jinit_AllBinaryEventCircularPool_1($max) {
        $this.jinit_BaseCircularPool_0()
        $this.initFields_AllBinaryEventCircularPool()
        $this.OBJECT_ARRAY = [object[]]::new($max)
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($max)
        return $this
    }
    [void] initAllBinaryEventCircularPool_1($allBinaryEventObjectFactoryInterface) {
        $this.circularIndexUtil.setIndex_1(0)
        $size = $this.circularIndexUtil.getSize_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.OBJECT_ARRAY[$index] = $allBinaryEventObjectFactoryInterface.getInstance_0()
        }
    }
}


