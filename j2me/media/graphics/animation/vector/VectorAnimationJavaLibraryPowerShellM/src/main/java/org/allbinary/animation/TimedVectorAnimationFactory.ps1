# Generated Code Do Not Modify
# package org.allbinary.animation

class TimedVectorAnimationFactory : JObject {
    static [string] $jinterfaces = ' VectorAnimationFactoryInterface '

    [void] initFields_TimedVectorAnimationFactory() {
    }

    [object] jinit_TimedVectorAnimationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimedVectorAnimationFactory()
        return $this
    }
    [object] getInstance_2($points, $basicColor) {
        return [TimedVectorAnimation]::new().jinit_TimedVectorAnimation_3($points, $basicColor, [AnimationBehavior]::getInstance_0())
        return $null
    }
}


