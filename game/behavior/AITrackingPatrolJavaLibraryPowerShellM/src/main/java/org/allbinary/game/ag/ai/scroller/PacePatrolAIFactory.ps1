# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class PacePatrolAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_PacePatrolAIFactory() {
    }

    [object] jinit_PacePatrolAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PacePatrolAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $hashtable.put_2([BasePatrolAI]::MAX_DISTANCE, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(220))
        return [PacePatrolAI]::new().jinit_PacePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput)
        return $null
    }
}


