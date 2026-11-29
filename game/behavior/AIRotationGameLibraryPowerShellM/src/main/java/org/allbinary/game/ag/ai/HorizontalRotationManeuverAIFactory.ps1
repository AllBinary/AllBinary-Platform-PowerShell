# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class HorizontalRotationManeuverAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_HorizontalRotationManeuverAIFactory() {
    }

    [object] jinit_HorizontalRotationManeuverAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HorizontalRotationManeuverAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [HorizontaRotationManeuverAI]::new().jinit_HorizontaRotationManeuverAI_2($ownerLayerInterface, $gameInput)
        return $null
    }
}


