# Generated Code Do Not Modify
# package org.allbinary.graphics

class PointFactory : JObject {
    [object] $ZERO_ZERO = $null
    static [object] $instance = $null

    static PointFactory() {
        [PointFactory]::instance = [PointFactory]::new().jinit_PointFactory_0()
    }

    [void] initFields_PointFactory() {
        $this.ZERO_ZERO = $this.createXYZ_3(0, 0, 0)
    }
    static [object] getInstance_0() {
        return [PointFactory]::instance
        return $null
    }
    [void] init_0() {
    }
    [object] jinit_PointFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointFactory()
        return $this
    }
    [object] createXY_2($x, $y) {
        return [GPoint]::new().jinit_GPoint_3($x, $y, 0)
        return $null
    }
    [object] createXYZ_3($x, $y, $z) {
        return [GPoint]::new().jinit_GPoint_3($x, $y, $z)
        return $null
    }
}


