# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class ArrayAI : BasicAI {
    [object] $artificialIntelligenceInterfaceArray = $null

    [void] initFields_ArrayAI() {
    }
    [object] jinit_ArrayAI_3($artificialIntelligenceInterface, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_ArrayAI()
        $this.artificialIntelligenceInterfaceArray = $artificialIntelligenceInterface
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $size = $this.artificialIntelligenceInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.artificialIntelligenceInterfaceArray[$index].processAI_1($allBinaryLayerManager)
        }
    }
    [object] getArtificialIntelligenceInterface_0() {
        return $this.artificialIntelligenceInterfaceArray
        return $null
    }
}


