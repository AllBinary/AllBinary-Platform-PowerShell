# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life

class LifeLayer : AllBinaryLayer {
    static [string] $jinterfaces = ' LifeVisitorInterface '

    [void] initFields_LifeLayer() {
    }
    [object] jinit_LifeLayer_0() {
        $this.jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [ViewPosition]::getInstanceD_0())
        $this.initFields_LifeLayer()
        return $this
    }
    [void] paint_1($graphics) {
    }
    [void] visit_1($lifeInterface) {
        $lifeInterface.add_1([JR]::i16(1))
    }
}


