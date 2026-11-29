# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class RandomPatrolAI : BasePatrolAI {
    [object] $changedDirection = $false

    [void] initFields_RandomPatrolAI() {
        $this.changedDirection = $true
    }
    [object] jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_RandomPatrolAI()
        $this.updateRandomDistance_0()
        return $this
    }
    [void] updateRandomDistance_0() {
        $this.currentDistance = [MyRandomFactory]::getInstance_0().getAbsoluteNextInt_1($this.maxDistance.intValue_0())
    }
    [void] processAI_1($allBinaryLayerManager) {
        ([BasePatrolAI]$this).update_0()
        ([BasePatrolAI]$this).processKeyAI_1($this.keyDirection)
        if ($this.changedDirection) {
            ([BasePatrolAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
            $this.updateRandomDistance_0()
            $this.changedDirection = $false
        }
    }
    [void] nextDirection_0() {
        ([BasePatrolAI]$this).nextDirection_0()
        $this.changedDirection = $true
    }
}


