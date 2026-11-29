# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class AllBinarySpriteRotationAnimationFactory : BaseImageAnimationFactory {
    static [string] $jinterfaces = ' ProceduralAnimationInterfaceFactoryInterface '
    [object] $animationFactorySpriteScaleUtil = $null

    [void] initFields_AllBinarySpriteRotationAnimationFactory() {
        $this.animationFactorySpriteScaleUtil = [AnimationFactorySpriteScaleUtil]::getInstance_0()
    }
    static [object] createWHDY_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $spriteRotationAnimationFactory = [AllBinarySpriteRotationAnimationFactory]::new().jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), (([int]$image_l.getHeight_0() -shr 2)), (([int]$image_l.getHeight_0() -shr 2)), 0, 0, $animationBehaviorFactory_l)
        $spriteRotationAnimationFactory.initWH_2($dx, $dy)
        return $spriteRotationAnimationFactory
        return $null
    }
    static [object] createWH_2($image_l, $animationBehaviorFactory_l) {
        return [AllBinarySpriteRotationAnimationFactory]::createWHDY_4($image_l, 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    static [object] createDXY_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $spriteRotationAnimationFactory = [AllBinarySpriteRotationAnimationFactory]::new().jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getHeight_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        $spriteRotationAnimationFactory.init_2($dx, $dy)
        return $spriteRotationAnimationFactory
        return $null
    }
    static [object] createDXYQ_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $spriteRotationAnimationFactory = [AllBinarySpriteRotationAnimationFactory]::new().jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), (([int]$image_l.getHeight_0() -shr 2)), (([int]$image_l.getHeight_0() -shr 2)), 0, 0, $animationBehaviorFactory_l)
        $spriteRotationAnimationFactory.init_2($dx, $dy)
        return $spriteRotationAnimationFactory
        return $null
    }
    static [object] createQ_2($image_l, $animationBehaviorFactory_l) {
        return [AllBinarySpriteRotationAnimationFactory]::new().jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), (([int]$image_l.getHeight_0() -shr 2)), (([int]$image_l.getHeight_0() -shr 2)), 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    static [object] createWHF_2($image_l, $animationBehaviorFactory_l) {
        return [AllBinarySpriteRotationAnimationFactory]::new().jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getHeight_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    [object] jinit_AllBinarySpriteRotationAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_AllBinarySpriteRotationAnimationFactory()
        if (([JR]::eq($animationBehaviorFactory_l, [AnimationBehaviorFactory]::getInstance_0()))) {
            [ForcedLogUtil]::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this)
        }
        return $this
    }
    [void] init_2($dx, $dy) {
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
    }
    [void] initWH_2($dx, $dy) {
        $this.init_2($dx, $dy)
        $this.animationFactoryInitializationVisitor.dx = [JR]::i32($this.animationFactoryInitializationVisitor.dx + [JR]::idiv([JR]::i32(-$this.animationFactoryInitializationVisitor.width), 5))
        $this.animationFactoryInitializationVisitor.dy = [JR]::i32($this.animationFactoryInitializationVisitor.dy + [JR]::idiv([JR]::i32(-$this.animationFactoryInitializationVisitor.height), 5))
    }
    [object] getInstance_1($instanceId) {
        $sprite = $this.animationFactorySpriteScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            return [AllBinaryAdjustedSpriteRotationAnimation]::new().jinit_AllBinaryAdjustedSpriteRotationAnimation_5($sprite, $this.getImage_0(), $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [AllBinarySpriteRotationAnimation]::new().jinit_AllBinarySpriteRotationAnimation_3($sprite, $this.getImage_0(), $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getInstanceAnimation_1($animationInterface) {
        return $this.getInstance_1(0)
        return $null
    }
}


