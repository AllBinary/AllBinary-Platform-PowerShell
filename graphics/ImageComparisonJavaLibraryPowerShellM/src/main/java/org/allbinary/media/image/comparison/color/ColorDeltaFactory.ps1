# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color

class ColorDeltaFactory : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static ColorDeltaFactory() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'ColorDeltaFactory'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [ColorDeltaFactory]::cacheInterface = [CacheInterfaceFactory]::getInstance_2([CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
            $logUtil_l.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN68068 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68068, [Exception])) {
                $e = $jcaughtN68068
            $logUtil_l.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN68068
            }
        }
    }

    [void] initFields_ColorDeltaFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    
    [object] jinit_ColorDeltaFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorDeltaFactory()
        return $this
    }
    static [object] getInstance_2($rgb1, $rgb2) {
        $colorDelta = [ColorDeltaFactory]::cacheInterface.get_1([ColorDelta]::getKey_2($rgb1, $rgb2))
        if (([JR]::isNull($colorDelta))) {
            $colorDelta = [ColorDelta]::new().jinit_ColorDelta_2($rgb1, $rgb2)
        }
        return $colorDelta
        return $null
    }
}


