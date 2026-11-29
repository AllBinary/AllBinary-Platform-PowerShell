# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorRotationAnimationInterfaceFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $currentPoints = $null
    [object] $basicColor = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_VectorRotationAnimationInterfaceFactory() {
        $this.currentPoints = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
    }
    [object] jinit_VectorRotationAnimationInterfaceFactory_3($currentPoints_l, $basicColor_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_VectorRotationAnimationInterfaceFactory()
        $this.currentPoints = $currentPoints_l
        $this.setBasicColorP_1($basicColor_l)
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [VectorRotationAnimation]::new().jinit_VectorRotationAnimation_3($this.currentPoints, $this.getBasicColorP_0(), $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


