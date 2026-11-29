# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class SpriteIndexedAnimationFactory : BaseImageAnimationFactory {
    static [string] $jinterfaces = ' ProceduralAnimationInterfaceFactoryInterface '
    [object] $animationFactorySpriteScaleUtil = $null
    [object] $basicColorArray = $null

    [void] initFields_SpriteIndexedAnimationFactory() {
        $this.animationFactorySpriteScaleUtil = [AnimationFactorySpriteScaleUtil]::getInstance_0()
        $this.basicColorArray = [BasicColorUtil]::getInstance_0().ZERO_ARRAY
    }
    static [object] createCWHDXY_7($image_l, $basicColorArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        return [SpriteIndexedAnimationFactory]::new().jinit_SpriteIndexedAnimationFactory_8($image_l, $basicColorArray_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, $dx, $dy, $animationBehaviorFactory_l)
        return $null
    }
    static [object] createCWH_5($image_l, $basicColorArray_l, $width, $height, $animationBehaviorFactory_l) {
        $spriteIndexedAnimationFactory = [SpriteIndexedAnimationFactory]::new().jinit_SpriteIndexedAnimationFactory_8($image_l, $basicColorArray_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $spriteIndexedAnimationFactory.initHWH_0()
        return $spriteIndexedAnimationFactory
        return $null
    }
    static [object] createWH_4($image_l, $width, $height, $animationBehaviorFactory_l) {
        return [SpriteIndexedAnimationFactory]::new().jinit_SpriteIndexedAnimationFactory_8($image_l, [BasicColorUtil]::getInstance_0().ZERO_ARRAY, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    [object] jinit_SpriteIndexedAnimationFactory_8($image_l, $basicColorArray_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_SpriteIndexedAnimationFactory()
        $this.basicColorArray = $basicColorArray_l
        return $this
    }
    [void] initHWH_0() {
        $this.animationFactoryInitializationVisitor.dx = [JR]::i32(-(([int]$this.animationFactoryInitializationVisitor.width -shr 2)))
        $this.animationFactoryInitializationVisitor.dy = [JR]::i32(-(([int]$this.animationFactoryInitializationVisitor.height -shr 2)))
        if ([AndroidUtil]::isAndroid_0()) {
            $this.animationFactoryInitializationVisitor.dx = [JR]::i32($this.animationFactoryInitializationVisitor.dx + 3)
        }
    }
    [object] getInstance_1($instanceId) {
        $sprite = $this.animationFactorySpriteScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            return [AdjustedSpriteIndexedAnimation]::new().jinit_AdjustedSpriteIndexedAnimation_6($sprite, $this.getImage_0(), $this.basicColorArray, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [SpriteIndexedAnimation]::new().jinit_SpriteIndexedAnimation_4($sprite, $this.getImage_0(), $this.basicColorArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getInstanceAnimation_1($animationInterface) {
        return $this.getInstance_1(0)
        return $null
    }
}


