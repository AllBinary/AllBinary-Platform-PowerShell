# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class ImageCaptionIndexedAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $animationFactoryImageScaleUtil = $null
    [object] $animationFactorySpriteScaleUtil = $null
    [object] $captionImage = $null
    [object] $spriteMovieImage = $null
    [object] $frameWidth = 0
    [object] $frameHeight = 0
    [object] $captionDx = 0
    [object] $captionDy = 0
    [object] $dx = 0
    [object] $dy = 0
    [object] $time = 0
    [object] $soundInterface = $null
    [object] $scaleProperties = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_ImageCaptionIndexedAnimationFactory() {
        $this.animationFactoryImageScaleUtil = [AnimationFactoryImageScaleUtil]::getInstance_0()
        $this.animationFactorySpriteScaleUtil = [AnimationFactorySpriteScaleUtil]::getInstance_0()
        $this.scaleProperties = [ScaleProperties]::instance
    }
    [object] jinit_ImageCaptionIndexedAnimationFactory_11($captionImage_l, $spriteMovieImage_l, $soundInterface_l, $frameWidth_l, $frameHeight_l, $captionDx_l, $captionDy_l, $dx_l, $dy_l, $time_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageCaptionIndexedAnimationFactory()
        if (([JR]::eq($animationBehaviorFactory_l, [AnimationBehaviorFactory]::getInstance_0()))) {
            [ForcedLogUtil]::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this)
        }
        $this.captionImage = $captionImage_l
        $this.spriteMovieImage = $spriteMovieImage_l
        $this.frameWidth = $frameWidth_l
        $this.frameHeight = $frameHeight_l
        $this.captionDx = $captionDx_l
        $this.captionDy = $captionDy_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        $this.time = $time_l
        $this.soundInterface = $soundInterface_l
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.captionImage, $this.captionImage.getWidth_0(), $this.captionImage.getHeight_0(), $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $animationInterface = [ImageAnimation]::new().jinit_ImageAnimation_2($scaledImage, $this.animationBehaviorFactory.getOrCreateInstance_0())
        $sprite = $this.animationFactorySpriteScaleUtil.createImage_5($this.spriteMovieImage, $this.frameWidth, $this.frameHeight, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $movieIndexedAnimationInterface = [SpriteIndexedAnimation]::new().jinit_SpriteIndexedAnimation_4($sprite, $this.spriteMovieImage, [BasicColorUtil]::getInstance_0().ZERO_ARRAY, $this.animationBehaviorFactory.getOrCreateInstance_0())
        $player = $this.soundInterface.getPlayerP_0()
        if (([JR]::isNull($player))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Sound Was not Initialized'))
        }
        return [CaptionIndexedAnimation]::new().jinit_CaptionIndexedAnimation_9($animationInterface, $movieIndexedAnimationInterface, $player, $this.captionDx, $this.captionDy, $this.dx, $this.dy, $this.time, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
        $this.scaleProperties = $scaleProperties_l
    }
}


