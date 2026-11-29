# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence

class ComboSequenceAI : SequenceAI {

    [void] initFields_ComboSequenceAI() {
    }
    [object] jinit_ComboSequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_ComboSequenceAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $artificialIntelligenceInterfaceArray_l = $this.getArtificialIntelligenceInterface_0()
        $size = $artificialIntelligenceInterfaceArray_l.Length
        $index_l = 0
        for (; ($index_l -lt $size); $index_l++) {
            $this.setIndex_1($index_l)
            ([SequenceAI]$this).processAI_1($allBinaryLayerManager)
        }
    }
}


