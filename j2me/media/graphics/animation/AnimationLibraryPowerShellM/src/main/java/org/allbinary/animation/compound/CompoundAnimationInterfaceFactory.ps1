# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class CompoundAnimationInterfaceFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $basicAnimationInterfaceFactoryInterfaceArrayP = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_CompoundAnimationInterfaceFactory() {
    }
    [object] jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_CompoundAnimationInterfaceFactory()
        $this.basicAnimationInterfaceFactoryInterfaceArrayP = $basicAnimationInterfaceFactoryInterfaceArray
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $size = $this.basicAnimationInterfaceFactoryInterfaceArrayP.Length
        $animationInterfaceArray = $this.createArray_1($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $animationInterfaceArray[$index] = $this.basicAnimationInterfaceFactoryInterfaceArrayP[$index].getInstance_1($instanceId)
        }
        return $this.createAnimation_1($animationInterfaceArray)
        return $null
    }
    [object] createArray_1($size) {
        return [NullAnimationFactory]::getFactoryInstance_0().EMPTY_ARRAY
        return $null
    }
    [object] createAnimation_1($animationInterfaceArray) {
        return [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        return $null
    }
    [object] getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return $this.basicAnimationInterfaceFactoryInterfaceArrayP
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
        $size = $this.basicAnimationInterfaceFactoryInterfaceArrayP.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.basicAnimationInterfaceFactoryInterfaceArrayP[$index].setInitialScale_1($scaleProperties)
        }
    }
}


