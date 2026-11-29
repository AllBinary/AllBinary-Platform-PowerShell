# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class AbstractArrayListPool : JObject {
    static [string] $jinterfaces = ' PoolInterface '
    [object] $commonStrings = $null
    [object] $buffers = $null
    [object] $cacheableInterfaceFactoryInterface = $null

    [void] initFields_AbstractArrayListPool() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.buffers = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbstractArrayListPool()
        $this.cacheableInterfaceFactoryInterface = $cacheableInterfaceFactoryInterface_l
        return $this
    }
    [void] clear_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [object] remove_1($key) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [void] add_1($cacheableInterface) {
        $this.buffers.add_1($cacheableInterface)
    }
    [void] addArray_1($cacheableInterfaces) {
        $index = 0
        for (; ($index -lt $cacheableInterfaces.Length); $index++) {
            $this.buffers.add_1($cacheableInterfaces[$index])
        }
    }
}


