# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class UpDownVectorAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_UpDownVectorAIFactory() {
    }

    [object] jinit_UpDownVectorAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UpDownVectorAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [UpDownVectorAI]::new().jinit_UpDownVectorAI_2($ownerLayerInterface, $gameInput)
        return $null
    }
}


