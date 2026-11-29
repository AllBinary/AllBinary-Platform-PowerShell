# Generated Code Do Not Modify
# package org.allbinary.game.init

class CommonGameInitialization : BaseGameInitialization {
    [object] $commonStrings = $null

    [void] initFields_CommonGameInitialization() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CommonGameInitialization_2($resourceInitializationArray_l, $portion_l) {
        $this.jinit_BaseGameInitialization_2($resourceInitializationArray_l, $portion_l)
        $this.initFields_CommonGameInitialization()
        return $this
    }
    [void] init_3($abeClientInformation, $commandListener, $level) {
        ([BaseGameInitialization]$this).init_3($abeClientInformation, $commandListener, $level)
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (((-not $this.isGameInitialized_0()) -and ($level -eq $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0()))) {
            $this.setGameInitialized_1($true)
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            [SmallIntegerSingletonFactory]::getInstance_0().init_0()
            $progressCanvas.addNormalPortion_2(50, 'Integers')
            [PointFactory]::getInstance_0().init_0()
            $progressCanvas.addNormalPortion_2(50, 'Points')
            [AngleFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2(50, 'Angles')
            $this.initGame_0()
            $this.resourceInitializationArray[$this.GAME_RESOURCES].init_0()
        }
        ([BaseGameInitialization]$this).resourceInitialization_1($level)
    }
    [void] initGame_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
}


