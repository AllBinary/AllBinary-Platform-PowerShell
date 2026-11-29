# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class HorizontalScreenPatrolAI : BasicAI {
    [object] $keyDirection = 0
    [object] $displayInfoSingleton = $null
    [object] $firingX = 0
    [object] $firedIndex = 0
    [object] $MAX_FIRE = 0
    [object] $timeDelayHelper = $null
    [object] $secondaryPlayerQueue = $null
    [object] $sound_0 = $null
    static [object] $SOUND_5 = $null

    static HorizontalScreenPatrolAI() {
        [HorizontalScreenPatrolAI]::SOUND_5 = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(433)
    }

    [void] initFields_HorizontalScreenPatrolAI() {
        $this.keyDirection = [Canvas]::LEFT
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.firingX = $this.displayInfoSingleton.getLastHalfWidth_0()
        $this.firedIndex = 0
        $this.MAX_FIRE = 28
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(240)
        $this.secondaryPlayerQueue = [SecondaryPlayerQueueFactory]::getInstance_0()
    }
    [object] jinit_HorizontalScreenPatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_HorizontalScreenPatrolAI()
        $this.sound_0 = $hashtable.get_1([HorizontalScreenPatrolAI]::SOUND_5)
        if (([JR]::isNull($this.sound_0))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Sound Provided!!'))
        }
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        ([BasicAI]$this).processKeyAI_1($this.keyDirection)
        if ($this.timeDelayHelper.isTimeTNT_0()) {
            $layerInterface = $this.getOwnerLayerInterface_0()
            $currentOwnerLayerX = $layerInterface.getXP_0()
            if (($currentOwnerLayerX -lt [JR]::i32(-$layerInterface.getWidth_0()))) {
                $y = [MyRandomFactory]::getInstance_0().getAbsoluteNextIntAllowZero_1(50)
                $layerInterface.setPosition_3([JR]::i32([JR]::i32($this.displayInfoSingleton.getLastWidth_0() + $layerInterface.getWidth_0()) + 50), $y, $layerInterface.getZP_0())
                $this.firedIndex = 0
                $this.firingX = [JR]::i32($this.displayInfoSingleton.getLastHalfWidth_0() + [MyRandomFactory]::getInstance_0().getNextInt_1($this.displayInfoSingleton.getLastHalfWidth_0()))
                $this.secondaryPlayerQueue.add_1($this.sound_0)
            }
            if ((($currentOwnerLayerX -lt $this.firingX) -and ($currentOwnerLayerX -gt [JR]::i32(-$layerInterface.getWidth_0())))) {
                ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
                $gameLayerManager = $allBinaryLayerManager
                $FIRE = ([int]([JR]::i32($gameLayerManager.getGameInfo_0().getCurrentLevel_0() + 12)) -shr 2)
                if (($FIRE -gt $this.MAX_FIRE)) {
                    $FIRE = $this.MAX_FIRE
                }
                if (($this.firedIndex -gt $FIRE)) {
                    $this.firedIndex = 0
                    $this.firingX = [JInteger]::MIN_VALUE
                }
                $this.firedIndex++
            }
        }
    }
    [void] nextDirection_0() {
    }
}


