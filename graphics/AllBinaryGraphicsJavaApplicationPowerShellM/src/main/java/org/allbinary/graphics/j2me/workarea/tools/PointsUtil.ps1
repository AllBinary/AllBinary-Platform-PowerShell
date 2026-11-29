# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class PointsUtil : JObject {
    static [object] $instance = $null

    static PointsUtil() {
        [PointsUtil]::instance = [PointsUtil]::new().jinit_PointsUtil_0()
    }

    [void] initFields_PointsUtil() {
    }

    [object] jinit_PointsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PointsUtil]::instance
        return $null
    }
    [object] doTransforms_3($pointVector, $angle, $fulcrumPoint) {
        return [VectorRotationGenerator]::getInstance_0().getListAtAngle_4($fulcrumPoint.getX_0(), $fulcrumPoint.getY_0(), $pointVector, [AngleFactory]::getInstance_0().getAt_1($angle.intValue_0()))
        return $null
    }
}


