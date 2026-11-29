# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class KeyPressesAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_KeyPressesAIFactory() {
    }

    [object] jinit_KeyPressesAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeyPressesAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $isSingleKeyProcessing = [InputFeatureFactory]::getInstance_0().isSingleKeyProcessing_0()
        if ($isSingleKeyProcessing) {
            return [KeyPressesAI]::new().jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput)
        } else {
            return [MultiKeyPressesAI]::new().jinit_MultiKeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput)
        }
        return $null
    }
}


