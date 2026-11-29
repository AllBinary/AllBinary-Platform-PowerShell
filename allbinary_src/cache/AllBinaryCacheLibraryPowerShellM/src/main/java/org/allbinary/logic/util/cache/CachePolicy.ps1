# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class CachePolicy : JObject {
    [object] $name = $null
    [object] $maxTime = 0L
    [object] $maxSize = 0L

    [void] initFields_CachePolicy() {
    }
    [object] jinit_CachePolicy_3($name_l, $maxTime_l, $maxSize_l) {
        $this.jinit_JObject_0()
        $this.initFields_CachePolicy()
        $this.name = $name_l
        $this.setMaxTime_1($maxTime_l)
        $this.setMaxSize_1($maxSize_l)
        return $this
    }
    [object] getMaxTime_0() {
        return $this.maxTime
        return $null
    }
    [void] setMaxTime_1($maxTime_l) {
        $this.maxTime = $maxTime_l
    }
    [object] getMaxSize_0() {
        return $this.maxSize
        return $null
    }
    [void] setMaxSize_1($maxSize_l) {
        $this.maxSize = $maxSize_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


