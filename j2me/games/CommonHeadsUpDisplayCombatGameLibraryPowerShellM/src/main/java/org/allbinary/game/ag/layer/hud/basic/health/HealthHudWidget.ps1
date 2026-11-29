# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.health

class HealthHudWidget : BasicHud {
    static [string] $jinterfaces = ' PaintableInterface HealthListenerInterface '
    [object] $healthScale = 0
    [object] $animationInterface = $null
    [object] $healthInterface = $null
    [object] $max = 0
    [object] $xArray = $null
    [object] $gameTickTimeDelayHelper = $null
    [object] $timeDelayHelper = $null
    [object] $slowBeatTimeDelayHelper = $null
    [object] $mediumBeatTimeDelayHelper = $null
    [object] $fastBeatTimeDelayHelper = $null

    [void] initFields_HealthHudWidget() {
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.timeDelayHelper = [NoTimeDelayHelper]::SINGLETON
        $this.slowBeatTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1280)
        $this.mediumBeatTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(640)
        $this.fastBeatTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(320)
    }
    [object] jinit_HealthHudWidget_4($animationInterface_l, $healthInterface_l, $location_l, $direction_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, [BasicColorFactory]::getInstance_0().WHITE)
        $this.initFields_HealthHudWidget()
        $this.animationInterface = $animationInterface_l
        $this.healthInterface = $healthInterface_l
        $this.healthInterface.addListener_1($this)
        $this.healthScale = [JR]::i32(([JR]::idiv($this.healthInterface.getMaxHealth_0(), 6)) + 1)
        $this.onHealthChange_0()
        $this.updateMaxWidth = [JR]::imul($healthInterface_l.getMaxHealth_0(), 16)
        $this.updateMaxHeight = 16
        $this.xArray = [int[]]::new(30)
        $this.update_0()
        return $this
    }
    [void] update_0() {
        if ((-not [JR]::isNull($this.xArray))) {
            $index = 0
            for (; ($index -lt $this.xArray.Length); $index++) {
                $this.xArray[$index] = [JR]::i32($this.getX_0() + ([JR]::imul($index, 16)))
            }
        }
    }
    [void] setX_1($x_l) {
        ([BasicHud]$this).setX_1($x_l)
        $this.update_0()
    }
    [void] onHealthChange_0() {
        $this.max = ([JR]::idiv($this.healthInterface.getHealth_0(), $this.healthScale))
        $this.timeDelayHelper = [NoTimeDelayHelper]::SINGLETON
        if ((($this.max -le 1) -and $this.healthInterface.isAlive_0())) {
            $this.max = 1
            if (([JR]::i32($this.healthScale - $this.healthInterface.getHealth_0()) -gt [JR]::idiv(([JR]::imul($this.healthScale, 2)), 3))) {
                $this.timeDelayHelper = $this.slowBeatTimeDelayHelper
            } elseif (([JR]::i32($this.healthScale - $this.healthInterface.getHealth_0()) -gt [JR]::idiv($this.healthScale, 3))) {
                $this.timeDelayHelper = $this.mediumBeatTimeDelayHelper
            } else {
                $this.timeDelayHelper = $this.fastBeatTimeDelayHelper
            }
        }
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $index = 0
        for (; ($index -lt $this.max); $index++) {
            if ($this.timeDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
                $this.animationInterface.paintXY_3($graphics, $this.xArray[$index], $this.getY_0())
            }
        }
    }
    [void] paintThreed_1($graphics) {
    }
}


