# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayRotationAnimationPool : BasicArrayListResetablePool {
    static [object] $IMAGE_ROTATION_ANIMATION_POOL = $null

    static ImageArrayRotationAnimationPool() {
        [ImageArrayRotationAnimationPool]::IMAGE_ROTATION_ANIMATION_POOL = [ImageArrayRotationAnimationPool]::new().jinit_ImageArrayRotationAnimationPool_1([ImageArrayRotationAnimationCacheableInterfaceFactory]::new().jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0())
    }

    [void] initFields_ImageArrayRotationAnimationPool() {
    }
    [object] jinit_ImageArrayRotationAnimationPool_1($cacheableInterfaceFactoryInterface_l) {
        $this.jinit_BasicArrayListResetablePool_1($cacheableInterfaceFactoryInterface_l)
        $this.initFields_ImageArrayRotationAnimationPool()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageArrayRotationAnimationPool]::IMAGE_ROTATION_ANIMATION_POOL
        return $null
    }
    [object] remove_1($key) {
        $cacheableInterface = ([BasicArrayListResetablePool]$this).remove_1($key)
        $allBinaryImageRotationAnimationInfo = $key
        $imageArrayRotationAnimationCacheable = ($cacheableInterface)
        $imageArrayRotationAnimationCacheable.setImageArray_1($allBinaryImageRotationAnimationInfo.getImageArray_0())
        return $cacheableInterface
        return $null
    }
}


