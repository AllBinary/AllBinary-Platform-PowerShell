# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class NumberOnOwnGroupSequenceAI : SequenceAI {
    [object] $numberOnSameTeam = $null

    [void] initFields_NumberOnOwnGroupSequenceAI() {
    }
    [object] jinit_NumberOnOwnGroupSequenceAI_4($numberOnSameTeam_l, $artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_NumberOnOwnGroupSequenceAI()
        $this.numberOnSameTeam = $numberOnSameTeam_l
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $layerInterface = $this.getOwnerLayerInterface_0()
        $index_l = $this.getIndex_0()
        if (($this.numberOnSameTeam.Length -gt $index_l)) {
            $size = [GroupLayerManagerListener]::getInstance_0().getGroupSizeFromInterface_1($layerInterface)
            if (($this.numberOnSameTeam[$index_l].intValue_0() -gt $size)) {
                $this.next_0()
            }
        }
        ([SequenceAI]$this).processAI_1($allBinaryLayerManager)
    }
}


