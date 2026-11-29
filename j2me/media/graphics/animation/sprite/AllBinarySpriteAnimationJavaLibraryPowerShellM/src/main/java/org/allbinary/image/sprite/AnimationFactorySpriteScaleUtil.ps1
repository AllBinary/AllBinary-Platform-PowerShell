# Generated Code Do Not Modify
# package org.allbinary.image.sprite

class AnimationFactorySpriteScaleUtil : JObject {
    [object] $imageCache = $null
    [object] $imageScaleUtil = $null
    [object] $openGLUtil = $null
    [object] $j2seMath = $null
    [object] $openGLESImageExclusionUtil = $null
    static [object] $instance = $null

    static AnimationFactorySpriteScaleUtil() {
        [AnimationFactorySpriteScaleUtil]::instance = [AnimationFactorySpriteScaleUtil]::new().jinit_AnimationFactorySpriteScaleUtil_0()
    }

    [void] initFields_AnimationFactorySpriteScaleUtil() {
        $this.imageCache = [ImageCacheFactory]::getInstance_0()
        $this.imageScaleUtil = [ImageScaleUtil]::getInstance_0()
        $this.openGLUtil = [OpenGLUtil]::getInstance_0()
        $this.j2seMath = [J2SEMath]::getInstance_0()
        $this.openGLESImageExclusionUtil = [OpenGLESImageExclusionUtil]::getInstance_0()
    }

    [object] jinit_AnimationFactorySpriteScaleUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnimationFactorySpriteScaleUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AnimationFactorySpriteScaleUtil]::instance
        return $null
    }
    [object] createImage_5($image, $width, $height, $scaleWidth, $scaleHeight) {
        $spriteFactory = [SpriteFactory]::getInstance_0()
        $sprite = $null
        $scaledImage = $null
        if ((($scaleWidth -ne 0) -and ($scaleHeight -ne 0))) {
            $scaleX = [JR]::f32(([JR]::f32($scaleWidth)) / ([JR]::f32($width)))
            $scaleY = [JR]::f32(([JR]::f32($scaleHeight)) / ([JR]::f32($height)))
            if ((((($scaleX -eq [JR]::f32(1.0)) -and ($scaleY -eq [JR]::f32(1.0)))) -or ((($scaleX -eq [JR]::f32(0.0)) -or ($scaleY -eq [JR]::f32(0.0)))))) {
                $scaledImage = $this.openGLUtil.addImage_1($image)
                $sprite = $spriteFactory.createSprite_3($scaledImage, $width, $height)
            } else {
                if ($this.openGLESImageExclusionUtil.isCustomScaling_1($image)) {
                    $width2 = $this.j2seMath.round_1([JR]::f32([JR]::f32(($scaleWidth)) - [JR]::f32(0.5)))
                    $height2 = $this.j2seMath.round_1([JR]::f32([JR]::f32(($scaleHeight)) - [JR]::f32(0.5)))
                    $multiplesOf16Width = [JR]::idiv($width2, 16)
                    $by16Width = [JR]::imul($multiplesOf16Width, 16)
                    $scaleX = [JR]::f32(([JR]::f32($by16Width)) / [JR]::f32($width))
                    $multiplesOf16Height = [JR]::idiv($height2, 16)
                    $by16Height = [JR]::imul($multiplesOf16Height, 16)
                    $scaleY = [JR]::f32(([JR]::f32($by16Height)) / [JR]::f32($height))
                    if (($scaleWidth -lt $width)) {
                        $scaleX = [JR]::f32($scaleX * [JR]::f32(2.35))
                    }
                    if (($scaleHeight -lt $height)) {
                        $scaleY = [JR]::f32($scaleY * [JR]::f32(2.35))
                    }
                }
                $scaledImage = $this.imageScaleUtil.createImage2_7($this.imageCache, $image, $scaleX, [JR]::f32(1.0), $scaleY, [JR]::f32(1.0), $true)
                $sprite = $spriteFactory.createSprite_3($scaledImage, [JR]::d2i(([JR]::f32([JR]::f32($width) * $scaleX))), [JR]::d2i(([JR]::f32([JR]::f32($height) * $scaleY))))
            }
        } else {
            $scaledImage = $this.openGLUtil.addImage_1($image)
            $sprite = $spriteFactory.createSprite_3($scaledImage, $width, $height)
        }
        return $sprite
        return $null
    }
}


