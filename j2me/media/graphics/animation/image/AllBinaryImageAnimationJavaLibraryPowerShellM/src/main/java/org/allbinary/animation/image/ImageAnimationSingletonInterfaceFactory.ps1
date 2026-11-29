# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageAnimationSingletonInterfaceFactory : SingletonAnimationInterfaceFactory {

    [void] initFields_ImageAnimationSingletonInterfaceFactory() {
    }
    [object] jinit_ImageAnimationSingletonInterfaceFactory_3($animationInterface_l, $width, $height) {
        $this.jinit_SingletonAnimationInterfaceFactory_1([ImageAnimation]::new().jinit_ImageAnimation_2([AnimationFrameToImageUtil]::getInstance_0().getInstanceWH_3($width, $height, $animationInterface_l), [AnimationBehavior]::getInstance_0()))
        $this.initFields_ImageAnimationSingletonInterfaceFactory()
        return $this
    }
}


