# Generated Code Do Not Modify
# package org.allbinary.animation

class IndependentVectorExplosionRotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' ProceduralAnimationInterfaceFactoryInterface '
    [object] $framePoints = $null
    [object] $vectorInfo = $null
    [object] $basicColor = $null
    [object] $vectorAnimationFactoryInterface = $null
    [object] $vectorExplosionGenerator = $null

    [void] initFields_IndependentVectorExplosionRotationAnimationFactory() {
        $this.framePoints = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
        $this.vectorExplosionGenerator = [VectorExplosionGenerator]::getInstance_0()
    }
    [object] jinit_IndependentVectorExplosionRotationAnimationFactory_3($vectorInfo_l, $basicColor_l, $vectorAnimationFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_IndependentVectorExplosionRotationAnimationFactory()
        $this.vectorInfo = $vectorInfo_l
        $this.basicColor = $basicColor_l
        $this.vectorAnimationFactoryInterface = $vectorAnimationFactoryInterface_l
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.framePoints = [VectorRotationGenerator]::getInstance_0().getInstance_1($this.vectorInfo)
    }
    [object] getInstanceAnimation_1($animationInterface) {
        $frame = 0
        if ((-not [JR]::isNull($animationInterface))) {
            $rotationAnimationInterface = $animationInterface
            $frame = $rotationAnimationInterface.getFrame_0()
        }
        $points = $this.vectorExplosionGenerator.getInstance_3($this.framePoints[$frame], 6, $this.vectorExplosionGenerator.ROTATION)
        return $this.vectorAnimationFactoryInterface.getInstance_2($points, $this.basicColor)
        return $null
    }
}


