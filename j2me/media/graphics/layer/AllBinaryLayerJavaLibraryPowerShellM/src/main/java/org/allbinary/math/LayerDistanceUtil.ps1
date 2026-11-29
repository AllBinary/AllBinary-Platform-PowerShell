# Generated Code Do Not Modify
# package org.allbinary.math

class LayerDistanceUtil : JObject {
    [object] $mathUtil = $null
    static [object] $instance = $null

    static LayerDistanceUtil() {
        [LayerDistanceUtil]::instance = [LayerDistanceUtil]::new().jinit_LayerDistanceUtil_0()
    }

    [void] initFields_LayerDistanceUtil() {
        $this.mathUtil = [MathUtil]::getInstance_0()
    }

    [object] jinit_LayerDistanceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerDistanceUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerDistanceUtil]::instance
        return $null
    }
    [object] getDistance_2($layerInterface, $layerInterface2) {
        $dx = [JR]::i32(([JR]::i32($layerInterface.getXP_0() + $layerInterface.getHalfWidth_0())) - ([JR]::i32($layerInterface2.getXP_0() + $layerInterface2.getHalfWidth_0())))
        $dy = [JR]::i32(([JR]::i32($layerInterface.getYP_0() + $layerInterface.getHalfHeight_0())) - ([JR]::i32($layerInterface2.getYP_0() + $layerInterface2.getHalfHeight_0())))
        return $this.mathUtil.sqrt_1([JR]::i32(([JR]::imul($dx, $dx)) + ([JR]::imul($dy, $dy))))
        return $null
    }
    [object] getDistance3D_2($layerInterface, $layerInterface2) {
        $dx = [JR]::i32(([JR]::i32($layerInterface.getXP_0() + $layerInterface.getHalfWidth_0())) - ([JR]::i32($layerInterface2.getXP_0() + $layerInterface2.getHalfWidth_0())))
        $dy = [JR]::i32(([JR]::i32($layerInterface.getYP_0() + $layerInterface.getHalfHeight_0())) - ([JR]::i32($layerInterface2.getYP_0() + $layerInterface2.getHalfHeight_0())))
        $dz = [JR]::i32(([JR]::i32($layerInterface.getZP_0() + $layerInterface.getHalfDepth_0())) - ([JR]::i32($layerInterface2.getZP_0() + $layerInterface2.getHalfDepth_0())))
        return $this.mathUtil.sqrt_1([JR]::i32([JR]::i32(([JR]::imul($dx, $dx)) + ([JR]::imul($dy, $dy))) + ([JR]::imul($dz, $dz))))
        return $null
    }
    [object] getDistanceAt_2($layerInterface, $point) {
        $dx = [JR]::i32($layerInterface.getXP_0() - $point.getX_0())
        $dy = [JR]::i32($layerInterface.getYP_0() - $point.getY_0())
        return $this.mathUtil.sqrt_1([JR]::i32(([JR]::imul($dx, $dx)) + ([JR]::imul($dy, $dy))))
        return $null
    }
}


