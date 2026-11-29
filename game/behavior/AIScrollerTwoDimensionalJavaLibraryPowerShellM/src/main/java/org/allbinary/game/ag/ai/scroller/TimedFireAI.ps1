# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class TimedFireAI : BasicAI {
    [object] $maxFireDelayTimeHelper = $null
    [object] $delay = 0
    static [object] $TIME = $null

    static TimedFireAI() {
        [TimedFireAI]::TIME = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(1)
    }

    [void] initFields_TimedFireAI() {
        $this.maxFireDelayTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
    }
    [object] jinit_TimedFireAI_3($delay_l, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_TimedFireAI()
        $this.delay = $delay_l
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $timeFiredInterface = $this.getOwnerLayerInterface_0()
        if (($this.maxFireDelayTimeHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime) -and (($timeFiredInterface.getLastFireTime_0() + $this.maxFireDelayTimeHelper.delay) -lt $this.maxFireDelayTimeHelper.getStartTime_0()))) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
            $this.maxFireDelayTimeHelper.delay = $this.delay
        }
    }
}


