# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class PoolType : JObject {
    [object] $cacheType = $null

    [void] initFields_PoolType() {
    }
    [object] jinit_PoolType_1($cacheType_l) {
        $this.jinit_JObject_0()
        $this.initFields_PoolType()
        $this.cacheType = $cacheType_l
        return $this
    }
    [object] getCacheType_0() {
        return $this.cacheType
        return $null
    }
    [object] toString_0() {
        $POOL_TYPE = 'PoolType: '
        return ($POOL_TYPE + $this.getCacheType_0().toString_0())
        return $null
    }
}


