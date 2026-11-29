# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical

class HorizontalManeuverAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_HorizontalManeuverAIFactory() {
    }

    [object] jinit_HorizontalManeuverAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HorizontalManeuverAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [HorizontalManeuverAI]::new().jinit_HorizontalManeuverAI_2($ownerLayerInterface, $gameInput)
        return $null
    }
}


