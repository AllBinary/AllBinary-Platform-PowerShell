# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathCacheFactory : BaseBasicArrayListCache {
    [object] $maxConcurrentPaths = 0
    [object] $maxPaths = 0
    static [object] $instance = $null

    static BasicGeographicMapExtractedPathCacheFactory() {
        [BasicGeographicMapExtractedPathCacheFactory]::instance = [BasicGeographicMapExtractedPathCacheFactory]::new().jinit_BasicGeographicMapExtractedPathCacheFactory_0()
    }

    [void] initFields_BasicGeographicMapExtractedPathCacheFactory() {
    }
    static [object] getInstance_0() {
        return [BasicGeographicMapExtractedPathCacheFactory]::instance
        return $null
    }
    [object] jinit_BasicGeographicMapExtractedPathCacheFactory_0() {
        $this.jinit_BaseBasicArrayListCache_0()
        $this.initFields_BasicGeographicMapExtractedPathCacheFactory()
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
    [object] getPath_0() {
        if (($this.list.size_0() -gt 0)) {
            return $this.list.removeAt_1(0)
        } else {
            return [BasicArrayListS]::new().jinit_BasicArrayListS_1($this.maxPaths)
        }
        return $null
    }
    [void] release_1($list_l) {
        $list_l.clear_0()
        $this.list.add_1($list_l)
    }
}


