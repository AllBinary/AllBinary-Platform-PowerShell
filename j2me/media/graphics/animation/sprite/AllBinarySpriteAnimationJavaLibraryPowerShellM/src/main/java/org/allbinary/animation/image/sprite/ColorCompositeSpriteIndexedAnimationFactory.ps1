# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class ColorCompositeSpriteIndexedAnimationFactory : BaseImageAnimationFactory {
    static [string] $jinterfaces = ' ProceduralAnimationInterfaceFactoryInterface '
    [object] $animationFactorySpriteScaleUtil = $null
    [object] $basicColorArray = $null

    [void] initFields_ColorCompositeSpriteIndexedAnimationFactory() {
        $this.animationFactorySpriteScaleUtil = [AnimationFactorySpriteScaleUtil]::getInstance_0()
    }
    [object] jinit_ColorCompositeSpriteIndexedAnimationFactory_5($image_l, $basicColorArray_l, $width, $height, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_ColorCompositeSpriteIndexedAnimationFactory()
        $this.basicColorArray = $basicColorArray_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $sprite = $this.animationFactorySpriteScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        return [SpriteIndexedAnimation]::new().jinit_SpriteIndexedAnimation_4($sprite, $this.getImage_0(), $this.basicColorArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [object] getInstanceAnimation_1($animationInterface) {
        return $this.getInstance_1(0)
        return $null
    }
}


