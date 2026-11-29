# Generated Code Do Not Modify
# package org.allbinary.image

class AnimationFactoryImageScaleUtil : JObject {
    [object] $imageScaleUtil = $null
    static [object] $instance = $null

    static AnimationFactoryImageScaleUtil() {
        [AnimationFactoryImageScaleUtil]::instance = [AnimationFactoryImageScaleUtil]::new().jinit_AnimationFactoryImageScaleUtil_0()
    }

    [void] initFields_AnimationFactoryImageScaleUtil() {
        $this.imageScaleUtil = [ImageJ2MEScaleUtil]::getInstance_0()
    }

    [object] jinit_AnimationFactoryImageScaleUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnimationFactoryImageScaleUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AnimationFactoryImageScaleUtil]::instance
        return $null
    }
    [object] createImage_5($image, $width, $height, $scaleWidth, $scaleHeight) {
        $scaledImage = $null
        if ((($scaleWidth -ne 0) -and ($scaleHeight -ne 0))) {
            $scaleX = [JR]::f32(([JR]::f32($scaleWidth)) / ([JR]::f32($width)))
            $scaleY = [JR]::f32(([JR]::f32($scaleHeight)) / ([JR]::f32($height)))
            if ((((($scaleX -eq [JR]::f32(1.0)) -and ($scaleY -eq [JR]::f32(1.0)))) -or ((($scaleX -eq [JR]::f32(0.0)) -or ($scaleY -eq [JR]::f32(0.0)))))) {
                $scaledImage = $image
            } else {
                $scaledWidth = [JR]::d2i(([JR]::f32($scaleX * [JR]::f32($width))))
                $scaledHeight = [JR]::d2i(([JR]::f32($scaleY * [JR]::f32($height))))
                $scaledImage = $this.imageScaleUtil.scale_3($image, $scaledWidth, $scaledHeight)
            }
        } else {
            $scaledImage = $image
        }
        return $scaledImage
        return $null
    }
    [void] processAdjust_1($baseImageAnimationFactory) {
        $scaleProperties = $baseImageAnimationFactory.getScalePropertiesP_0()
        if ((($scaleProperties.scaleWidth -ne 0) -and ($scaleProperties.scaleHeight -ne 0))) {
            $animationFactoryInitializationVisitor = $baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP_0()
            $scaleX = [JR]::f32(([JR]::f32($scaleProperties.scaleWidth)) / ([JR]::f32($animationFactoryInitializationVisitor.width)))
            $scaleY = [JR]::f32(([JR]::f32($scaleProperties.scaleHeight)) / ([JR]::f32($animationFactoryInitializationVisitor.height)))
            if ((((($scaleX -eq [JR]::f32(1.0)) -and ($scaleY -eq [JR]::f32(1.0)))) -or ((($scaleX -eq [JR]::f32(0.0)) -or ($scaleY -eq [JR]::f32(0.0)))))) {
            } else {
                $animationFactoryInitializationVisitor.dx = [JR]::d2i(([JR]::f32([JR]::f32($animationFactoryInitializationVisitor.originalDx) * $scaleX)))
                $animationFactoryInitializationVisitor.dy = [JR]::d2i(([JR]::f32([JR]::f32($animationFactoryInitializationVisitor.originalDy) * $scaleY)))
            }
        } else {
        }
    }
}


