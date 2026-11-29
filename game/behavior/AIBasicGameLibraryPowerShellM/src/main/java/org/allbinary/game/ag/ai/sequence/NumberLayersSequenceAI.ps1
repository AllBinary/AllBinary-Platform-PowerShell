# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence

class NumberLayersSequenceAI : SequenceAI {
    [object] $numberOfLayersLeft = 0

    [void] initFields_NumberLayersSequenceAI() {
    }
    [object] jinit_NumberLayersSequenceAI_4($numberOfEnemiesLeft, $artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_NumberLayersSequenceAI()
        $this.numberOfLayersLeft = $numberOfEnemiesLeft
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if (($this.getIndex_0() -eq 0)) {
            if (($allBinaryLayerManager.getSize_0() -lt $this.numberOfLayersLeft)) {
                $this.setIndex_1(1)
            }
        }
        ([SequenceAI]$this).processAI_1($allBinaryLayerManager)
    }
}


