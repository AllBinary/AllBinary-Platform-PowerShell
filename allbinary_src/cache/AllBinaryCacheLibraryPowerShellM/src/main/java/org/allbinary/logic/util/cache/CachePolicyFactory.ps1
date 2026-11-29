# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class CachePolicyFactory : JObject {
    [object] $NAME = $null
    [object] $MAX_TIME_THOUSAND_MAX = $null
    [object] $THIRTY_MINUTES_TEN_THOUSAND_MAX = $null
    [object] $THIRTY_MINUTES_FIFTY_THOUSAND_MAX = $null
    [object] $ONE_MINUTE_FIVE_MAX = $null
    [object] $ONE_MINUTE_TEN_MAX = $null
    [object] $ONE_MINUTE_ONE_HUNDRED_MAX = $null
    static [object] $instance = $null

    static CachePolicyFactory() {
        [CachePolicyFactory]::instance = [CachePolicyFactory]::new().jinit_CachePolicyFactory_0()
    }

    [void] initFields_CachePolicyFactory() {
        $this.NAME = 'lru'
        $this.MAX_TIME_THOUSAND_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JLong]::MAX_VALUE, 1000)
        $this.THIRTY_MINUTES_TEN_THOUSAND_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JR]::imul([JR]::imul(1000, 60), 30), 10000)
        $this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JR]::imul([JR]::imul(1000, 60), 30), 100000)
        $this.ONE_MINUTE_FIVE_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JR]::imul([JR]::imul(1000, 60), 1), 5)
        $this.ONE_MINUTE_TEN_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JR]::imul([JR]::imul(1000, 60), 1), 10)
        $this.ONE_MINUTE_ONE_HUNDRED_MAX = [CachePolicy]::new().jinit_CachePolicy_3($this.NAME, [JR]::imul([JR]::imul(1000, 60), 1), 100)
    }

    [object] jinit_CachePolicyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CachePolicyFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CachePolicyFactory]::instance
        return $null
    }
}


