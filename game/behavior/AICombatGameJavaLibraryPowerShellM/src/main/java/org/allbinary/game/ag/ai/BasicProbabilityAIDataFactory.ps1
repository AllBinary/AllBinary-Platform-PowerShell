# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class BasicProbabilityAIDataFactory : JObject {

    [void] initFields_BasicProbabilityAIDataFactory() {
    }

    [object] jinit_BasicProbabilityAIDataFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicProbabilityAIDataFactory()
        return $this
    }
    [object] getInstance_0() {
        $likelyhoodIntegerArray = [JR]::newArray2('object', [JR]::i32([Canvas]::KEY_NUM9 + 1), 2)
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $likelyhoodIntegerArray[[Canvas]::UP][0] = $smallIntegerSingletonFactory.getAt_1(0)
        $likelyhoodIntegerArray[[Canvas]::UP][1] = $smallIntegerSingletonFactory.getAt_1(10)
        $likelyhoodIntegerArray[[Canvas]::DOWN][0] = $smallIntegerSingletonFactory.getAt_1(10)
        $likelyhoodIntegerArray[[Canvas]::DOWN][1] = $smallIntegerSingletonFactory.getAt_1(14)
        $likelyhoodIntegerArray[[Canvas]::LEFT][0] = $smallIntegerSingletonFactory.getAt_1(14)
        $likelyhoodIntegerArray[[Canvas]::LEFT][1] = $smallIntegerSingletonFactory.getAt_1(18)
        $likelyhoodIntegerArray[[Canvas]::RIGHT][0] = $smallIntegerSingletonFactory.getAt_1(18)
        $likelyhoodIntegerArray[[Canvas]::RIGHT][1] = $smallIntegerSingletonFactory.getAt_1(22)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM7][0] = $smallIntegerSingletonFactory.getAt_1(22)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM7][1] = $smallIntegerSingletonFactory.getAt_1(26)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM9][0] = $smallIntegerSingletonFactory.getAt_1(26)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM9][1] = $smallIntegerSingletonFactory.getAt_1(30)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM1][0] = $smallIntegerSingletonFactory.getAt_1(30)
        $likelyhoodIntegerArray[[Canvas]::KEY_NUM1][1] = $smallIntegerSingletonFactory.getAt_1(40)
        $repeatLikelyhoodIntegerArray = [object[]]::new([JR]::i32([Canvas]::KEY_NUM9 + 1))
        $repeatLikelyhoodIntegerArray[[Canvas]::UP] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::DOWN] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::LEFT] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::RIGHT] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::KEY_NUM7] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::KEY_NUM9] = $smallIntegerSingletonFactory.getAt_1(0)
        $repeatLikelyhoodIntegerArray[[Canvas]::KEY_NUM1] = $smallIntegerSingletonFactory.getAt_1(10)
        $inputProbability = [InputProbability]::new().jinit_InputProbability_4($likelyhoodIntegerArray, $repeatLikelyhoodIntegerArray, 42, [NoTimeDelayHelper]::SINGLETON)
        return $inputProbability.toHashtable_0()
        return $null
    }
}


