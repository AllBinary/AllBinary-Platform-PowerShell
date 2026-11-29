# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathCacheFactory : JObject {
    [object] $basicArrayListUtil = $null
    [object] $hashtable = $null
    static [object] $pathFactory = $null

    static PathCacheFactory() {
        [PathCacheFactory]::pathFactory = [PathCacheFactory]::new().jinit_PathCacheFactory_0()
    }

    [void] initFields_PathCacheFactory() {
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    [object] jinit_PathCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathCacheFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PathCacheFactory]::pathFactory
        return $null
    }
    [object] getSize_0() {
        return $this.hashtable.size_0()
        return $null
    }
    [void] add_2($pathId, $list) {
        $this.hashtable.put_2($pathId, $list)
    }
    [void] remove_1($pathId) {
        $this.hashtable.remove_1($pathId)
    }
    [void] removeAll_0() {
        $this.hashtable.clear_0()
        if (($this.hashtable.size_0() -gt 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Did not clear'))
        }
    }
    [object] getOrCreate_1($pathIdInteger) {
        $listCanBeNull = $this.hashtable.get_1($pathIdInteger)
        if (([JR]::isNull($listCanBeNull))) {
            $listCanBeNull = $this.basicArrayListUtil.getImmutableInstance_0()
        }
        return $listCanBeNull
        return $null
    }
}


