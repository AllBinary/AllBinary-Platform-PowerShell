# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class RandomPatrolAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_RandomPatrolAIFactory() {
    }

    [object] jinit_RandomPatrolAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RandomPatrolAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [RandomPatrolAI]::new().jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput)
        return $null
    }
}


