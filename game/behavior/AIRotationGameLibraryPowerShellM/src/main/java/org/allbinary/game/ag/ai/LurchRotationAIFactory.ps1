# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class LurchRotationAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_LurchRotationAIFactory() {
    }

    [object] jinit_LurchRotationAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LurchRotationAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [LurchRotationAI]::new().jinit_LurchRotationAI_2($ownerLayerInterface, $gameInput)
        return $null
    }
}


