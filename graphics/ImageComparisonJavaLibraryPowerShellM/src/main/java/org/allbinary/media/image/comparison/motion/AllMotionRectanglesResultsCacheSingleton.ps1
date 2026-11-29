# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class AllMotionRectanglesResultsCacheSingleton : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static AllMotionRectanglesResultsCacheSingleton() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'MotionRectanglesResultsCacheSingleton'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [AllMotionRectanglesResultsCacheSingleton]::cacheInterface = [CacheInterfaceFactory]::getInstance_2([CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().ONE_MINUTE_FIVE_MAX)
            $logUtil_l.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN67910 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67910, [Exception])) {
                $e = $jcaughtN67910
            $logUtil_l.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN67910
            }
        }
    }

    [void] initFields_AllMotionRectanglesResultsCacheSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    
    [object] jinit_AllMotionRectanglesResultsCacheSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllMotionRectanglesResultsCacheSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [AllMotionRectanglesResultsCacheSingleton]::cacheInterface
        return $null
    }
}


