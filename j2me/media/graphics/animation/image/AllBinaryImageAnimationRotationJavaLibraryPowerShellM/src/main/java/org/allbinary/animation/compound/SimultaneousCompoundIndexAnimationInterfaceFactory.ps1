# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundIndexAnimationInterfaceFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $basicAnimationInterfaceFactoryInterfaceArray = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_SimultaneousCompoundIndexAnimationInterfaceFactory() {
    }
    [object] jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_SimultaneousCompoundIndexAnimationInterfaceFactory()
        $this.basicAnimationInterfaceFactoryInterfaceArray = $basicAnimationInterfaceFactoryInterfaceArray_l
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $size = $this.basicAnimationInterfaceFactoryInterfaceArray.Length
        $animationInterfaceArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $animationInterfaceArray[$index] = $this.basicAnimationInterfaceFactoryInterfaceArray[$index].getInstance_1($instanceId)
        }
        return $this.getOrCreate_1($animationInterfaceArray)
        return $null
    }
    [object] getOrCreate_1($animationInterfaceArray) {
        return [SimultaneousCompoundIndexAnimation]::new().jinit_SimultaneousCompoundIndexAnimation_2($animationInterfaceArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [object] getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return $this.basicAnimationInterfaceFactoryInterfaceArray
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


