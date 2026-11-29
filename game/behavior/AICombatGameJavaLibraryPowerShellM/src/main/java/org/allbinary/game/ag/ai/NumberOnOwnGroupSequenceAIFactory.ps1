# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class NumberOnOwnGroupSequenceAIFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_NumberOnOwnGroupSequenceAIFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_NumberOnOwnGroupSequenceAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NumberOnOwnGroupSequenceAIFactory()
        return $this
    }
    [object] getInstance_4($hashtable, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput) {
        $integerArray = [NumberInSameGroupSequence]::getInstance_0().NUMBER_ON_SAME_TEAM_SEQUENCE
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        for (; ($index -lt $integerArray.Length); $index++) {
            $integerCanBeNull = $hashtable.get_1($integerArray[$index])
            if (([JR]::isNull($integerCanBeNull))) {
                break
            }
            $list.add_1($integerCanBeNull)
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Total AI Properties: ')
        $stringBuffer.appendint_1($list.size_0())
        $stringBuffer.append_1(' == Total AI: ')
        $stringBuffer.appendint_1($artificialIntelligenceInterface.Length)
        $stringBuffer.append_1(' + 1')
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.GET_INSTANCE)
        if (([JR]::i32($artificialIntelligenceInterface.Length - 1) -gt $list.size_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not enough AI properties.'))
        }
        if (([JR]::i32($artificialIntelligenceInterface.Length - 1) -lt $list.size_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Too Many AI properties.'))
        }
        $numberOnSameTeam = [object[]]::new($list.size_0())
        $index = 0
        for (; ($index -lt $numberOnSameTeam.Length); $index++) {
            $numberOnSameTeam[$index] = $list.objectArray[$index]
        }
        return [NumberOnOwnGroupSequenceAI]::new().jinit_NumberOnOwnGroupSequenceAI_4($numberOnSameTeam, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput)
        return $null
    }
}


