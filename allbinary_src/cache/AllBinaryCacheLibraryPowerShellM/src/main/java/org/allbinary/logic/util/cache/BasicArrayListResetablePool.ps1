# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class BasicArrayListResetablePool : AbstractArrayListPool {

    [void] initFields_BasicArrayListResetablePool() {
    }
    [object] jinit_BasicArrayListResetablePool_1($cacheableInterfaceFactoryInterface_l) {
        $this.jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface_l)
        $this.initFields_BasicArrayListResetablePool()
        return $this
    }
    [void] clear_0() {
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
}


