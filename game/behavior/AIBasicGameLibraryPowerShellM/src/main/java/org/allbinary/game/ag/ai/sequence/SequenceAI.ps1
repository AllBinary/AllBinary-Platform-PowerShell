# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence

class SequenceAI : ArrayAI {
    [object] $index = 0
    static [object] $SEQUENCE_AI = 'Sequence AI'

    [void] initFields_SequenceAI() {
    }
    [object] jinit_SequenceAI_3($artificialIntelligenceInterfaceArray_l, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_ArrayAI_3($artificialIntelligenceInterfaceArray_l, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_SequenceAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $this.getArtificialIntelligenceInterface_0()[$this.index].processAI_1($allBinaryLayerManager)
    }
    [void] next_0() {
        $this.index++
        $artificialIntelligenceInterface = $this.getSelectedArtificialIntelligenceInterface_0()
        if (($artificialIntelligenceInterface.getId_0() -eq [ArtificialIntelligence]::AI_ID)) {
            $artificialIntelligenceTransitionInterface = $artificialIntelligenceInterface
            $artificialIntelligenceTransitionInterface.transition_0()
        }
    }
    [object] getIndex_0() {
        return $this.index
        return $null
    }
    [void] setIndex_1($index_l) {
        $this.index = $index_l
    }
    [object] getSelectedArtificialIntelligenceInterface_0() {
        return $this.getArtificialIntelligenceInterface_0()[$this.index]
        return $null
    }
    [object] getName_0() {
        return [SequenceAI]::SEQUENCE_AI
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([ArrayAI]$this).toString_0())
        $stringBuffer.append_1(' Selected AI: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getSelectedArtificialIntelligenceInterface_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


