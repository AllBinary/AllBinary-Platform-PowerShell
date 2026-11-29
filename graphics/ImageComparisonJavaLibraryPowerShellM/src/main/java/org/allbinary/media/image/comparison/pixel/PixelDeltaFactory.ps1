# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel

class PixelDeltaFactory : JObject {
    [object] $logUtil = $null
    static [object] $cacheInterface = $null

    static PixelDeltaFactory() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $STATIC_BLOCK = 'Static Block'
        $instance = 'PixelDeltaFactory'
        try {
            $logUtil_l.putF_3($commonStrings.START, $instance, $STATIC_BLOCK)
            [PixelDeltaFactory]::cacheInterface = [CacheInterfaceFactory]::getInstance_2([CacheTypeFactory]::getInstance_0().CACHE, [CachePolicyFactory]::getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
            $logUtil_l.putF_3($commonStrings.END, $instance, $STATIC_BLOCK)
        } catch {
            $jcaughtN68483 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68483, [Exception])) {
                $e = $jcaughtN68483
            $logUtil_l.put_4($commonStrings.EXCEPTION, $instance, $STATIC_BLOCK, $e)
            } else {
                throw $jcaughtN68483
            }
        }
    }

    [void] initFields_PixelDeltaFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    
    [object] jinit_PixelDeltaFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PixelDeltaFactory()
        return $this
    }
    static [object] getInstance_4($x, $y, $rgb1, $rgb2) {
        $point = [PointFactory]::getInstance_0().createXY_2($x, $y)
        $colorDelta = [ColorDeltaFactory]::getInstance_2($rgb1, $rgb2)
        $pixelDelta = [PixelDeltaFactory]::cacheInterface.get_1([PixelDelta]::getKey_2($point, $colorDelta))
        if (([JR]::isNull($pixelDelta))) {
            $pixelDelta = [PixelDelta]::new().jinit_PixelDelta_2($point, $colorDelta)
        }
        return $pixelDelta
        return $null
    }
}


