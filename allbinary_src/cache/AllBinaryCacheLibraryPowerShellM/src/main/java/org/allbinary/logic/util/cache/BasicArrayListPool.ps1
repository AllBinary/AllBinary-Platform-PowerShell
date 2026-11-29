# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class BasicArrayListPool : AbstractArrayListPool {

    [void] initFields_BasicArrayListPool() {
    }
    [object] jinit_BasicArrayListPool_1($cacheableInterfaceFactoryInterface_l) {
        $this.jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface_l)
        $this.initFields_BasicArrayListPool()
        return $this
    }
    [void] clear_0() {
        $this.buffers.clear_0()
    }
    [object] remove_1($key) {
        $size = $this.buffers.size_0()
        if (($size -gt 0)) {
            return $this.buffers.removeAt_1([JR]::i32($size - 1))
        } else {
            return $this.cacheableInterfaceFactoryInterface.getInstance_1($key)
        }
        return $null
    }
    [void] addAll_1($usedList) {
        $index = $usedList.size_0()
        for (; ((--$index) -ge 0); ) {
            $anyType = $usedList.objectArray[$index]
            $this.add_1($anyType)
        }
        $usedList.clear_0()
    }
    [void] releaseUsedBackToPool_1($usedList) {
        $index = $usedList.size_0()
        for (; ((--$index) -ge 0); ) {
            $list = $usedList.objectArray[$index]
            if (($list.size_0() -eq 0)) {
                $usedList.removeAt_1($index)
                $this.add_1($list)
            }
        }
    }
}


