# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryScreenRelationalImageAnimationInterfaceFactory : BaseImageAnimationFactory {
    [object] $lastImage = $null

    [void] initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory() {
        $this.lastImage = [NullImage]::NULL_IMAGE
    }
    [object] jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2($image_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), 0, 0, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
        if ((-not [JR]::eq($this.lastImage, [NullImage]::NULL_IMAGE))) {
            $androidImageInterface = $this.lastImage
            $androidImageInterface.getBitmap_0().recycle_0()
        }
        $scale = [ScreenRelationalUtil]::getInstance_0().getScaleImage_1($image_l)
        $this.lastImage = [ImageScaleUtil]::getInstance_0().createImage_5([GameFeatureImageCacheFactory]::getInstance_0(), $this.getImage_0(), $scale, $scale, $false)
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [ImageAnimation]::new().jinit_ImageAnimation_2($this.lastImage, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


