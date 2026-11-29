# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class CacheTypeFactory : JObject {
    [object] $NO_CACHE = $null
    [object] $CACHE = $null
    [object] $SET = $null
    [object] $CACHE_VECTOR = $null
    static [object] $instance = $null

    static CacheTypeFactory() {
        [CacheTypeFactory]::instance = [CacheTypeFactory]::new().jinit_CacheTypeFactory_0()
    }

    [void] initFields_CacheTypeFactory() {
        $this.NO_CACHE = [CacheType]::new().jinit_CacheType_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.CACHE = [CacheType]::new().jinit_CacheType_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.SET = [CacheType]::new().jinit_CacheType_2([StringUtil]::getInstance_0().EMPTY_STRING, 'Set')
        $this.CACHE_VECTOR = [CacheType]::new().jinit_CacheType_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
    }

    [object] jinit_CacheTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CacheTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CacheTypeFactory]::instance
        return $null
    }
}


