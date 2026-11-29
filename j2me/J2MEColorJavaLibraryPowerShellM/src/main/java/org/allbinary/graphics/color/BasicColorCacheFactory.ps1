# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColorCacheFactory : JObject {
    [object] $hashtable = $null
    static [object] $instance = $null

    static BasicColorCacheFactory() {
        [BasicColorCacheFactory]::instance = [BasicColorCacheFactory]::new().jinit_BasicColorCacheFactory_0()
    }

    [void] initFields_BasicColorCacheFactory() {
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    static [object] getInstance_0() {
        return [BasicColorCacheFactory]::instance
        return $null
    }
    [object] jinit_BasicColorCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicColorCacheFactory()
        return $this
    }
    [void] add_1($basicDefaultColor) {
        $this.hashtable.put_2($basicDefaultColor.intValue_0(), $basicDefaultColor)
    }
    [object] getAndOrCreate_1($integer) {
        $basicColor = $this.hashtable.get_1($integer)
        if (([JR]::isNull($basicColor))) {
            $basicColor = [BasicColorFactory]::getInstance_0().createInstance_1($integer.intValue_0())
            $this.hashtable.put_2($integer, $basicColor)
        }
        return $basicColor
        return $null
    }
}


