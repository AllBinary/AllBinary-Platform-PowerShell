# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class PoolTypeFactory : JObject {
    [object] $VECTOR_POOL = $null
    static [object] $instance = $null

    static PoolTypeFactory() {
        [PoolTypeFactory]::instance = [PoolTypeFactory]::new().jinit_PoolTypeFactory_0()
    }

    [void] initFields_PoolTypeFactory() {
        $this.VECTOR_POOL = [PoolType]::new().jinit_PoolType_1([CacheTypeFactory]::getInstance_0().NO_CACHE)
    }

    [object] jinit_PoolTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PoolTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PoolTypeFactory]::instance
        return $null
    }
}


