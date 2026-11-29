# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorExplosionAnimationFactory : JObject {
    static [string] $jinterfaces = ' ProceduralAnimationInterfaceFactoryInterface '
    [object] $vectorExplosionGenerator = $null
    [object] $basicColor = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_VectorExplosionAnimationFactory() {
        $this.vectorExplosionGenerator = [VectorExplosionGenerator]::getInstance_0()
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
    }
    [object] jinit_VectorExplosionAnimationFactory_2($basicColor_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_VectorExplosionAnimationFactory()
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [object] getInstanceAnimation_1($animationInterface) {
        $vectorRotationAnimationInterface = $animationInterface
        $frame = $vectorRotationAnimationInterface.getFrame_0()
        $framePoints = $vectorRotationAnimationInterface.getPoints_1($frame)
        $points = $this.vectorExplosionGenerator.getInstance_3($framePoints, 6, $this.vectorExplosionGenerator.ROTATION)
        return [VectorRotationAnimation]::new().jinit_VectorRotationAnimation_3($points, $this.getBasicColorP_0(), $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
}


