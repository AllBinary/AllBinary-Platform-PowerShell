# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class NullAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '
    static [object] $NULL_AI = $null

    static NullAIFactory() {
        [NullAIFactory]::NULL_AI = [NullAI]::new().jinit_NullAI_0()
    }

    [void] initFields_NullAIFactory() {
    }

    [object] jinit_NullAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        return [NullAIFactory]::NULL_AI
        return $null
    }
    static [object] getInstance_0() {
        return [NullAIFactory]::NULL_AI
        return $null
    }
}


