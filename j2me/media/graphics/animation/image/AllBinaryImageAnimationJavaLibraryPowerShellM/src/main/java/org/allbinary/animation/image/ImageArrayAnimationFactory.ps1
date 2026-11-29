# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $dx = 0
    [object] $dy = 0
    [object] $imageArray = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_ImageArrayAnimationFactory() {
        $this.dx = 0
        $this.dy = 0
    }
    [object] jinit_ImageArrayAnimationFactory_4($imageArray_l, $dx_l, $dy_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageArrayAnimationFactory()
        $this.imageArray = $imageArray_l
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        if ((($this.dx -ne 0) -or ($this.dy -ne 0))) {
            return [AdjustedImageArrayAnimation]::new().jinit_AdjustedImageArrayAnimation_4($this.imageArray, $this.dx, $this.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [ImageArrayAnimation]::new().jinit_ImageArrayAnimation_2($this.imageArray, [AnimationBehavior]::getInstance_0())
        }
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


