# Generated Code Do Not Modify
# package org.allbinary.image

class AnimationFrameToImageUtil : JObject {
    static [object] $instance = $null

    static AnimationFrameToImageUtil() {
        [AnimationFrameToImageUtil]::instance = [AnimationFrameToImageUtil]::new().jinit_AnimationFrameToImageUtil_0()
    }

    [void] initFields_AnimationFrameToImageUtil() {
    }

    [object] jinit_AnimationFrameToImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnimationFrameToImageUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AnimationFrameToImageUtil]::instance
        return $null
    }
    [object] getInstanceTranslate_3($width, $height, $animationInterface) {
        $image = [GameFeatureImageCacheFactory]::getInstance_0().get_3([JR]::getClass([AnimationFrameToImageUtil]::instance).getName_0(), (([int]([JR]::imul($width, 3)) -shr 1)), (([int]([JR]::imul($height, 3)) -shr 1)))
        $graphics = $image.getGraphics_0()
        $tranlateX = (([int]$width -shr 2))
        $tranlateY = (([int]$height -shr 2))
        $graphics.translate_2($tranlateX, $tranlateY)
        $animationInterface.paintXY_3($graphics, 0, 0)
        $graphics.translate_2([JR]::i32(-$tranlateX), [JR]::i32(-$tranlateY))
        return $image
        return $null
    }
    [object] getInstanceWH_3($width, $height, $animationInterface) {
        $image = [GameFeatureImageCacheFactory]::getInstance_0().get_3([JR]::getClass([AnimationFrameToImageUtil]::instance).getName_0(), $width, $height)
        $graphics = $image.getGraphics_0()
        $animationInterface.paintXY_3($graphics, 0, 0)
        return $image
        return $null
    }
}


