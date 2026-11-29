# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class IndexedBasicArrayListCache : BaseBasicArrayListCache {
    static [string] $jinterfaces = ' CacheInterface '
    [object] $commonStrings = $null
    [object] $size = 0
    [object] $index = 0

    [void] initFields_IndexedBasicArrayListCache() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.size = 0
        $this.index = 0
    }
    static [object] createCache_1($size_l) {
        $indexedBasicArrayListCache = [IndexedBasicArrayListCache]::new().jinit_IndexedBasicArrayListCache_0()
        $indexedBasicArrayListCache.init_1($size_l)
        return $indexedBasicArrayListCache
        return $null
    }
    [object] jinit_IndexedBasicArrayListCache_0() {
        $this.jinit_BaseBasicArrayListCache_0()
        $this.initFields_IndexedBasicArrayListCache()
        return $this
    }
    [void] init_1($size_l) {
        if (($this.size -lt $size_l)) {
            $this.list.ensureCapacity_1($size_l)
            $index_l = [JR]::i32($size_l - 1)
            for (; ($index_l -ge $this.size); $index_l--) {
                $this.addDefault_0()
            }
            $this.size = $size_l
        }
    }
    [object] getAt_1($index_l) {
        return $this.list.objectArray[$index_l]
        return $null
    }
    [void] addDefault_0() {
    }
    [void] addObject_1($anyType) {
        $this.list.add_1($anyType)
    }
    [void] add_1($cacheableInterface) {
        $this.list.add_1($cacheableInterface)
    }
    [void] addArray_1($cacheableInterfaces) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Imple'))
    }
    [void] clear_0() {
        $this.index = 0
    }
}


