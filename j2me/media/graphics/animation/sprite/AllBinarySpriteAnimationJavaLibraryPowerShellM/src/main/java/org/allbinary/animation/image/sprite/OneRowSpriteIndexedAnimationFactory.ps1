# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class OneRowSpriteIndexedAnimationFactory : BaseImageAnimationFactory {
    [object] $animationFactorySpriteScaleUtil = $null

    [void] initFields_OneRowSpriteIndexedAnimationFactory() {
        $this.animationFactorySpriteScaleUtil = [AnimationFactorySpriteScaleUtil]::getInstance_0()
    }
    static [object] createFactoryDX_3($image_l, $dx, $animationBehaviorFactory_l) {
        $oneRowSpriteIndexedAnimationFactory = [OneRowSpriteIndexedAnimationFactory]::new().jinit_OneRowSpriteIndexedAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getHeight_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        $oneRowSpriteIndexedAnimationFactory.initW_1($dx)
        return $oneRowSpriteIndexedAnimationFactory
        return $null
    }
    static [object] createFactoryDXY_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $oneRowSpriteIndexedAnimationFactory = [OneRowSpriteIndexedAnimationFactory]::new().jinit_OneRowSpriteIndexedAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getHeight_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        $oneRowSpriteIndexedAnimationFactory.init_2($dx, $dy)
        return $oneRowSpriteIndexedAnimationFactory
        return $null
    }
    static [object] createFactoryWH_4($image_l, $width, $height, $animationBehaviorFactory_l) {
        return [OneRowSpriteIndexedAnimationFactory]::new().jinit_OneRowSpriteIndexedAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    static [object] createFactory_2($image_l, $animationBehaviorFactory_l) {
        return [OneRowSpriteIndexedAnimationFactory]::new().jinit_OneRowSpriteIndexedAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getHeight_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    [object] jinit_OneRowSpriteIndexedAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_OneRowSpriteIndexedAnimationFactory()
        return $this
    }
    [void] init_2($dx, $dy) {
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
    }
    [void] initW_1($dx) {
        $this.init_2($dx, 0)
        $this.animationFactoryInitializationVisitor.dx = [JR]::i32($this.animationFactoryInitializationVisitor.dx + [JR]::i32(-(([int]$this.animationFactoryInitializationVisitor.width -shr 2))))
    }
    [object] getInstance_1($instanceId) {
        $sprite = $this.animationFactorySpriteScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            return [AdjustedSpriteIndexedAnimation]::new().jinit_AdjustedSpriteIndexedAnimation_6($sprite, $this.getImage_0(), [BasicColorUtil]::getInstance_0().ZERO_ARRAY, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [SpriteIndexedAnimation]::new().jinit_SpriteIndexedAnimation_4($sprite, $this.getImage_0(), [BasicColorUtil]::getInstance_0().ZERO_ARRAY, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
}


