# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class CapturedBufferedImagesCacheSingleton : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static CapturedBufferedImagesCacheSingleton() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'CapturedBufferedImagesCacheSingleton'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [CapturedBufferedImagesCacheSingleton]::cacheInterface = [CacheInterfaceFactory]::getInstance_2(([CacheTypeFactory]::getInstance_0().SET), ([CachePolicyFactory]::getInstance_0().ONE_MINUTE_FIVE_MAX))
            $logUtil_l.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN68045 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68045, [Exception])) {
                $e = $jcaughtN68045
            $logUtil_l.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN68045
            }
        }
    }

    [void] initFields_CapturedBufferedImagesCacheSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CapturedBufferedImagesCacheSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_CapturedBufferedImagesCacheSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [CapturedBufferedImagesCacheSingleton]::cacheInterface
        return $null
    }
    
}


