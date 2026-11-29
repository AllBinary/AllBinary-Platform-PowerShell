# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparisonResultCacheSingleton : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static ImageComparisonResultCacheSingleton() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'ImageComparisonCacheSingleton'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [ImageComparisonResultCacheSingleton]::cacheInterface = [CacheInterfaceFactory]::getInstance_2([CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().ONE_MINUTE_FIVE_MAX)
            $logUtil_l.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN67905 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67905, [Exception])) {
                $e = $jcaughtN67905
            $logUtil_l.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN67905
            }
        }
    }

    [void] initFields_ImageComparisonResultCacheSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    
    [object] jinit_ImageComparisonResultCacheSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparisonResultCacheSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageComparisonResultCacheSingleton]::cacheInterface
        return $null
    }
}


