# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class LineAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $basicColor = $null

    [void] initFields_LineAnimationFactory() {
    }
    [object] jinit_LineAnimationFactory_1($basicColor_l) {
        $this.jinit_JObject_0()
        $this.initFields_LineAnimationFactory()
        $this.basicColor = $basicColor_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [LineAnimation]::new().jinit_LineAnimation_1($this.basicColor)
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


