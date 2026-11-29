# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorAnimationFactory : JObject {
    static [string] $jinterfaces = ' VectorAnimationFactoryInterface '

    [void] initFields_VectorAnimationFactory() {
    }

    [object] jinit_VectorAnimationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorAnimationFactory()
        return $this
    }
    [object] getInstance_2($points, $basicColor) {
        return [VectorAnimation]::new().jinit_VectorAnimation_3($points, $basicColor, [AnimationBehavior]::getInstance_0())
        return $null
    }
}


