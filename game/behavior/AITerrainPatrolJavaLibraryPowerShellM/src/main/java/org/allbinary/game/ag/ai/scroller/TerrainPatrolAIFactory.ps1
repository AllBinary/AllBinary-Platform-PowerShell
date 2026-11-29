# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class TerrainPatrolAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_TerrainPatrolAIFactory() {
    }

    [object] jinit_TerrainPatrolAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TerrainPatrolAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $hashtable.put_2([BasePatrolAI]::MAX_DISTANCE, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(220))
        return [TerrainPatrolAI]::new().jinit_TerrainPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput)
        return $null
    }
}


