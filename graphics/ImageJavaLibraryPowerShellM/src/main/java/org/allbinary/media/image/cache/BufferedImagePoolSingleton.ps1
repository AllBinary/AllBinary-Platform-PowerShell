# Generated Code Do Not Modify
# package org.allbinary.media.image.cache

class BufferedImagePoolSingleton : JObject {
    static [object] $poolInterface = $null

    static BufferedImagePoolSingleton() {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'BufferedImagePoolSingleton'
        try {
            $logUtil.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [BufferedImagePoolSingleton]::poolInterface = [PoolInterfaceFactory]::getInstance_3([BufferedImageCacheableFactory]::new().jinit_BufferedImageCacheableFactory_0(), [PoolTypeFactory]::getInstance_0().VECTOR_POOL, [CachePolicyFactory]::getInstance_0().MAX_TIME_THOUSAND_MAX)
            $logUtil.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN67867 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67867, [Exception])) {
                $e = $jcaughtN67867
            $logUtil.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN67867
            }
        }
    }

    [void] initFields_BufferedImagePoolSingleton() {
    }
    
    [object] jinit_BufferedImagePoolSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImagePoolSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [BufferedImagePoolSingleton]::poolInterface
        return $null
    }
}


