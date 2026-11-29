# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class ConsolidatedMotionRectanglesResultsCacheSingleton : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static ConsolidatedMotionRectanglesResultsCacheSingleton() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'MotionRectanglesResultsCacheSingleton'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [ConsolidatedMotionRectanglesResultsCacheSingleton]::cacheInterface = [CacheInterfaceFactory]::getInstance_2([CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().ONE_MINUTE_FIVE_MAX)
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

    [void] initFields_ConsolidatedMotionRectanglesResultsCacheSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    
    [object] jinit_ConsolidatedMotionRectanglesResultsCacheSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_ConsolidatedMotionRectanglesResultsCacheSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [ConsolidatedMotionRectanglesResultsCacheSingleton]::cacheInterface
        return $null
    }
}


