# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class RandomPatrolFlockingFiringAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_RandomPatrolFlockingFiringAIFactory() {
    }

    [object] jinit_RandomPatrolFlockingFiringAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RandomPatrolFlockingFiringAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $artificialIntelligenceInterface = [object[]]::new(2)
        $artificialIntelligenceInterface[0] = [RandomPatrolAI]::new().jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput)
        $artificialIntelligenceInterface[1] = [TimedFireAI]::new().jinit_TimedFireAI_3(1800, $ownerLayerInterface, $gameInput)
        return [ArrayAI]::new().jinit_ArrayAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput)
        return $null
    }
}


