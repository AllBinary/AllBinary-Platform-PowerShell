# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class InputProbability : JObject {
    [object] $likelyhoodIntegerArray = $null
    [object] $repeatLikelyhoodIntegerArray = $null
    [object] $max = 0
    [object] $timeDelayHelper = $null
    static [object] $INPUT_PROBABILITY = $null

    static InputProbability() {
        [InputProbability]::INPUT_PROBABILITY = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
    }

    [void] initFields_InputProbability() {
    }
    [object] jinit_InputProbability_4($likelyhoodIntegerArray_l, $repeatLikelyhoodIntegerArray_l, $max_l, $timeDelayHelper_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputProbability()
        $this.likelyhoodIntegerArray = $likelyhoodIntegerArray_l
        $this.repeatLikelyhoodIntegerArray = $repeatLikelyhoodIntegerArray_l
        $this.max = $max_l
        $this.timeDelayHelper = $timeDelayHelper_l
        return $this
    }
    [object] getLikelyhoodIntegerArray_0() {
        return $this.likelyhoodIntegerArray
        return $null
    }
    [object] getRepeatLikelyhoodIntegerArray_0() {
        return $this.repeatLikelyhoodIntegerArray
        return $null
    }
    [object] getMax_0() {
        return $this.max
        return $null
    }
    [object] getTimeDelayHelper_0() {
        return $this.timeDelayHelper
        return $null
    }
    [object] toHashtable_0() {
        $hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $hashtable.put_2([InputProbability]::INPUT_PROBABILITY, $this)
        return $hashtable
        return $null
    }
}


