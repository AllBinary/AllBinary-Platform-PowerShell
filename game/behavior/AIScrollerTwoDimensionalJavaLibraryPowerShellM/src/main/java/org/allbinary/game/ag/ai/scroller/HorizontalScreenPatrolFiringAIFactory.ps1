# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class HorizontalScreenPatrolFiringAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_HorizontalScreenPatrolFiringAIFactory() {
    }

    [object] jinit_HorizontalScreenPatrolFiringAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HorizontalScreenPatrolFiringAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [HorizontalScreenPatrolAI]::new().jinit_HorizontalScreenPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput)
        return $null
    }
}


