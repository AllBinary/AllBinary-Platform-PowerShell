# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.life

class LivesHudWidget : BasicHud {
    static [string] $jinterfaces = ' PaintableInterface '
    [object] $lifeInterface = $null
    [object] $xArray = $null
    [object] $animationInterface = $null

    [void] initFields_LivesHudWidget() {
    }
    [object] jinit_LivesHudWidget_4($animationInterface_l, $lifeInterface_l, $location_l, $direction_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, [BasicColorFactory]::getInstance_0().WHITE)
        $this.initFields_LivesHudWidget()
        $this.lifeInterface = $lifeInterface_l
        $size = $this.getLifeInterface_0().getMaxlives_0()
        $this.xArray = [int[]]::new($size)
        $this.animationInterface = $animationInterface_l
        $this.updateMaxWidth = [JR]::imul($this.lifeInterface.getMaxlives_0(), 16)
        $this.updateMaxHeight = 16
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        ([BasicHud]$this).updateMeasurement_1($graphics)
        $maxLives = $this.getLifeInterface_0().getMaxlives_0()
        $index = 0
        for (; ($index -lt $maxLives); $index++) {
            $this.xArray[$index] = [JR]::i32($this.getX_0() + ([JR]::imul($index, 16)))
        }
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        ([BasicHud]$this).onDisplayChangeEvent_1($displayChangeEvent)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] setX_1($x_l) {
        ([BasicHud]$this).setX_1($x_l)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $index = $this.getLifeInterface_0().get_0()
        for (; ((--$index) -ge 0); ) {
            $this.animationInterface.paintXY_3($graphics, $this.xArray[$index], $this.getY_0())
        }
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getLifeInterface_0() {
        return $this.lifeInterface
        return $null
    }
}


