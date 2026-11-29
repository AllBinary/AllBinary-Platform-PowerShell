# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathsCacheFactory : BaseBasicArrayListCache {
    [object] $maxConcurrentPaths = 0
    [object] $maxPaths = 0
    static [object] $instance = $null

    static BasicGeographicMapExtractedPathsCacheFactory() {
        [BasicGeographicMapExtractedPathsCacheFactory]::instance = [BasicGeographicMapExtractedPathsCacheFactory]::new().jinit_BasicGeographicMapExtractedPathsCacheFactory_0()
    }

    [void] initFields_BasicGeographicMapExtractedPathsCacheFactory() {
    }
    static [object] getInstance_0() {
        return [BasicGeographicMapExtractedPathsCacheFactory]::instance
        return $null
    }
    [object] jinit_BasicGeographicMapExtractedPathsCacheFactory_0() {
        $this.jinit_BaseBasicArrayListCache_0()
        $this.initFields_BasicGeographicMapExtractedPathsCacheFactory()
        return $this
    }
    [void] init_2($maxConcurrentPaths_l, $maxPaths_l) {
        if (($maxConcurrentPaths_l -ne $this.maxConcurrentPaths)) {
            $index = $maxConcurrentPaths_l
            for (; ($index -ge $this.maxConcurrentPaths); $index--) {
                $this.list.add_1([BasicArrayListS]::new().jinit_BasicArrayListS_1($maxPaths_l))
            }
            $this.maxConcurrentPaths = $maxConcurrentPaths_l
        }
        $this.maxPaths = $maxPaths_l
    }
    [object] getPaths_0() {
        if (($this.list.size_0() -gt 0)) {
            return $this.list.removeAt_1(0)
        } else {
            return [BasicArrayListS]::new().jinit_BasicArrayListS_1($this.maxPaths)
        }
        return $null
    }
    [void] release_1($list_l) {
        $index = [JR]::i32($list_l.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            [BasicGeographicMapExtractedPathCacheFactory]::getInstance_0().release_1($list_l.get_1($index))
        }
        $list_l.clear_0()
        $this.list.add_1($list_l)
    }
}


