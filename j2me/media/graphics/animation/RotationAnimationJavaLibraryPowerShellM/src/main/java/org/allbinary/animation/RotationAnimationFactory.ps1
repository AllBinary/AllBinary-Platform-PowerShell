# Generated Code Do Not Modify
# package org.allbinary.animation

class RotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
    [object] $totalAngle = 0
    [object] $angleIncrement = 0

    [void] initFields_RotationAnimationFactory() {
    }
    static [object] createFactory_0() {
        $totalAngle_l = [AngleFactory]::getInstance_0().TOTAL_ANGLE
        return [RotationAnimationFactory]::new().jinit_RotationAnimationFactory_2($totalAngle_l, [JR]::i16(([JR]::idiv($totalAngle_l, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))))
        return $null
    }
    [object] jinit_RotationAnimationFactory_2($totalAngle_l, $angleIncrement_l) {
        $this.jinit_JObject_0()
        $this.initFields_RotationAnimationFactory()
        $this.totalAngle = $totalAngle_l
        $this.angleIncrement = $angleIncrement_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [NullRotationAnimation]::createTotalAngle_3([AngleInfo]::getInstance_1($this.angleIncrement), $this.totalAngle, [AnimationBehavior]::getInstance_0())
        return $null
    }
    [object] getInstanceAnimation_1($animationInterface) {
        return [NullRotationAnimation]::createTotalAngle_3([AngleInfo]::getInstance_1($this.angleIncrement), $this.totalAngle, [AnimationBehavior]::getInstance_0())
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


