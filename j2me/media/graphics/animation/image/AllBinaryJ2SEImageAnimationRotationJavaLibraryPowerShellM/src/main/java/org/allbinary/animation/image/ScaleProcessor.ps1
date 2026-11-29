# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ScaleProcessor : ScaleBaseProcessor {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageScaleUtil = $null
    static [object] $instanceC = $null

    static ScaleProcessor() {
        [ScaleProcessor]::instanceC = [ScaleProcessor]::new().jinit_ScaleProcessor_0()
    }

    [void] initFields_ScaleProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageScaleUtil = [ImageScaleUtil]::getInstance_0()
    }

    [object] jinit_ScaleProcessor_0() {
        $this.jinit_ScaleBaseProcessor_0()
        $this.initFields_ScaleProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [ScaleProcessor]::instanceC
        return $null
    }
    [void] update_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY) {
        try {
            $this.imageScaleUtil.scale2_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY)
        } catch {
            $jcaughtN72483 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72483, [Exception])) {
                $e = $jcaughtN72483
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN72483
            }
        }
    }
}


