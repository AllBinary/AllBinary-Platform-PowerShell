# Generated Code Do Not Modify
# package org.allbinary.game.health

class HealthBar : Paintable {
    static [string] $jinterfaces = ' HealthListenerInterface '
    [object] $animationInterface = $null
    [object] $healthInterface = $null
    [object] $allbinaryLayer = $null

    [void] initFields_HealthBar() {
    }
    [object] jinit_HealthBar_4($layerInterface, $healthInterface_l, $animationInterface_l, $direction) {
        $this.jinit_Paintable_0()
        $this.initFields_HealthBar()
        $this.allbinaryLayer = $layerInterface
        $this.animationInterface = $animationInterface_l
        $this.healthInterface = $healthInterface_l
        $this.healthInterface.addListener_1($this)
        $this.onHealthChange_0()
        return $this
    }
    [void] onHealthChange_0() {
        $this.animationInterface.onHealthChange_1([JR]::idiv([JR]::imul($this.healthInterface.getHealth_0(), $this.allbinaryLayer.getWidth_0()), $this.healthInterface.getMaxHealth_0()))
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, 0, 0)
    }
    [void] paintThreed_1($graphics) {
        $this.animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0)
    }
}


