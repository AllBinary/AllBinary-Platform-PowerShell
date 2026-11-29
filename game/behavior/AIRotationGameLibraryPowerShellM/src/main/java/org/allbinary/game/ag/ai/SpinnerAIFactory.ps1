# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class SpinnerAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_SpinnerAIFactory() {
    }

    [object] jinit_SpinnerAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpinnerAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $direction = [int[]]@([Canvas]::LEFT)
        return [SpinnerAI]::new().jinit_SpinnerAI_3($direction, $ownerLayerInterface, $gameInput)
        return $null
    }
}


