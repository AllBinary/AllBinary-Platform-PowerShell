# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health

class HealLayer : AllBinaryLayer {
    static [string] $jinterfaces = ' HealthVisitorInterface '

    [void] initFields_HealLayer() {
    }
    [object] jinit_HealLayer_0() {
        $this.jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [ViewPosition]::getInstanceD_0())
        $this.initFields_HealLayer()
        return $this
    }
    [void] paint_1($graphics) {
    }
    [void] visit_1($healthInterface) {
        if ($healthInterface.isAlive_0()) {
            $healthInterface.healMax_0()
        } else {
            $this.logUtil.putF_3('Heal attempt on dead: Does not currently occur', $this, 'visit')
        }
    }
}


