# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points

class PointsLayer : AllBinaryLayer {
    [object] $points = 0

    [void] initFields_PointsLayer() {
    }
    [object] jinit_PointsLayer_1($points_l) {
        $this.jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [ViewPosition]::getInstanceD_0())
        $this.initFields_PointsLayer()
        $this.points = $points_l
        return $this
    }
    [void] paint_1($graphics) {
    }
    [void] visit_1($scoreableInterface) {
        $scoreableInterface.addPoints_1($this.points)
    }
}


