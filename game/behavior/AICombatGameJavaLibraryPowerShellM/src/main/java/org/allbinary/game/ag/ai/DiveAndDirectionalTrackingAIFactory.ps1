# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class DiveAndDirectionalTrackingAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_DiveAndDirectionalTrackingAIFactory() {
    }

    [object] jinit_DiveAndDirectionalTrackingAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DiveAndDirectionalTrackingAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $visitorCanBeNull = $hashtable.get_1([BasicAI]::AI_VISITOR)
        if (([JR]::isNull($visitorCanBeNull))) {
            $visitorCanBeNull = [ThrustAIVisitorFactory]::getInstance_0()
        }
        $hashtable2 = [BasicProbabilityAIDataFactory]::new().jinit_BasicProbabilityAIDataFactory_0().getInstance_0()
        $hashtable2.put_2([BasicAI]::AI_VISITOR, [LastKeyAIVisitorFactory]::getInstance_0())
        $artificialIntelligenceInterface = [BasicRandomAIFactory]::new().jinit_BasicRandomAIFactory_0().getInstance_3($hashtable2, $ownerLayerInterface, $gameInput)
        return [DiveAndDirectionalTrackingAI]::new().jinit_DiveAndDirectionalTrackingAI_4($ownerLayerInterface, $artificialIntelligenceInterface, $gameInput, $visitorCanBeNull)
        return $null
    }
}


