# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical

class BasicRandomAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_BasicRandomAIFactory() {
    }

    [object] jinit_BasicRandomAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicRandomAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $visitor = $hashtable.get_1([BasicAI]::AI_VISITOR)
        if (([JR]::isNull($visitor))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Visitor Provided'))
        }
        $inputProbability = $hashtable.get_1([InputProbability]::INPUT_PROBABILITY)
        return [BasicRandomAI]::new().jinit_BasicRandomAI_4($ownerLayerInterface, $gameInput, $inputProbability, $visitor)
        return $null
    }
}


