# Generated Code Do Not Modify
# package org.allbinary.layer

class AllBinaryLayerCircularPool : BaseCircularPool {

    [void] initFields_AllBinaryLayerCircularPool() {
    }
    [object] jinit_AllBinaryLayerCircularPool_0() {
        $this.jinit_BaseCircularPool_0()
        $this.initFields_AllBinaryLayerCircularPool()
        return $this
    }
    [void] initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total) {
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($total)
        $this.OBJECT_ARRAY = [object[]]::new($total)
        $localIndex = 0
        for (; ($localIndex -lt $total); $localIndex++) {
            $this.OBJECT_ARRAY[$localIndex] = $allbinaryLayerFactoryInterface.getInstance_0()
        }
    }
}


