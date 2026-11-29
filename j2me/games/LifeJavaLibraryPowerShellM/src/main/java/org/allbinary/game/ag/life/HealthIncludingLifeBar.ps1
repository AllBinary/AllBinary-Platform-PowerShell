# Generated Code Do Not Modify
# package org.allbinary.game.ag.life

class HealthIncludingLifeBar : Paintable {
    static [string] $jinterfaces = ' HealthListenerInterface '
    [object] $animationInterface = $null
    [object] $life = $null
    [object] $healthInterface = $null
    [object] $allbinaryLayer = $null

    [void] initFields_HealthIncludingLifeBar() {
    }
    static [object] createHealthIncludingLifeBar_5($layerInterface, $life_l, $healthInterface_l, $location, $direction) {
        return [HealthIncludingLifeBar]::new().jinit_HealthIncludingLifeBar_5($layerInterface, $life_l, $healthInterface_l, [HealthBarTwodAnimation]::new().jinit_HealthBarTwodAnimation_2($layerInterface, $location), $direction)
        return $null
    }
    [object] jinit_HealthIncludingLifeBar_5($layerInterface, $life_l, $healthInterface_l, $animationInterface_l, $direction) {
        $this.jinit_Paintable_0()
        $this.initFields_HealthIncludingLifeBar()
        $this.allbinaryLayer = $layerInterface
        $this.animationInterface = $animationInterface_l
        $this.life = $life_l
        $this.healthInterface = $healthInterface_l
        $this.healthInterface.addListener_1($this)
        $this.onHealthChange_0()
        return $this
    }
    [void] onHealthChange_0() {
        $this.animationInterface.onHealthChange_1([JR]::idiv(([JR]::imul(([JR]::i32($this.healthInterface.getHealth_0() + ([JR]::imul($this.healthInterface.getMaxHealth_0(), $this.life.get_0())))), $this.allbinaryLayer.getWidth_0())), ([JR]::i32($this.healthInterface.getMaxHealth_0() + ([JR]::imul($this.healthInterface.getMaxHealth_0(), $this.life.getStartLives_0()))))))
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, 0, 0)
    }
    [void] paintThreed_1($graphics) {
        $this.animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0)
    }
}


