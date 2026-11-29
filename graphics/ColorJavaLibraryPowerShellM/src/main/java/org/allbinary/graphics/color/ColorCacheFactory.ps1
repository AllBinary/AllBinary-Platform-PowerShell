# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorCacheFactory : JObject {
    static [object] $cacheInterface = $null

    static ColorCacheFactory() {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        try {
            $logUtil.putF_3($commonStrings.START, [ColorCacheFactory], $STATIC_BLOCK)
            [ColorCacheFactory]::cacheInterface = [AutomaticCacheInterfaceFactory]::getInstance_3([ColorCacheableFactory]::new().jinit_ColorCacheableFactory_0(), [CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
            $logUtil.putF_3($commonStrings.END, [ColorCacheFactory], $STATIC_BLOCK)
        } catch {
            $jcaughtN67866 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67866, [Exception])) {
                $e = $jcaughtN67866
            $logUtil.put_4($commonStrings.EXCEPTION, [ColorCacheFactory], $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN67866
            }
        }
    }

    [void] initFields_ColorCacheFactory() {
    }
    
    [object] jinit_ColorCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorCacheFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorCacheFactory]::cacheInterface
        return $null
    }
}


