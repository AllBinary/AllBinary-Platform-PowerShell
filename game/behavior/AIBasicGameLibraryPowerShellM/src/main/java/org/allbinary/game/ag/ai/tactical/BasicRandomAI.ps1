# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical

class BasicRandomAI : BasicAI {
    [object] $i_random = 0
    [object] $inputProbability = $null
    [object] $visitor = $null
    [object] $keyArray = $null
    [object] $myRandomFactory = $null

    [void] initFields_BasicRandomAI() {
        $this.i_random = 0
        $this.keyArray = [int[]]@([Canvas]::UP, [Canvas]::DOWN, [Canvas]::LEFT, [Canvas]::RIGHT, [Canvas]::KEY_NUM1, [Canvas]::KEY_NUM7, [Canvas]::KEY_NUM9)
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
    }
    [object] jinit_BasicRandomAI_4($ownerLayerInterface_l, $gameInput_l, $inputProbability_l, $visitor_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_BasicRandomAI()
        $this.inputProbability = $inputProbability_l
        $this.visitor = $visitor_l
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if ($this.inputProbability.getTimeDelayHelper_0().isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            $this.i_random = $this.myRandomFactory.getAbsoluteNextInt_1($this.inputProbability.getMax_0())
            $repeat = $false
            $repeatLikelyhoodIntegerArray = $this.inputProbability.getRepeatLikelyhoodIntegerArray_0()
            if ((($this.getLastKey_0() -ne [JR]::i32(-1)) -and ($repeatLikelyhoodIntegerArray[$this.getLastKey_0()].intValue_0() -ge $this.i_random))) {
                $repeat = $true
            }
            if ((-not $repeat)) {
                $likelyhoodIntegerArray = $this.inputProbability.getLikelyhoodIntegerArray_0()
                $this.i_random = $this.myRandomFactory.getAbsoluteNextInt_1($this.inputProbability.getMax_0())
                $size = $this.keyArray.Length
                $likelyhoodIntegerKeyArray = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $key = $this.keyArray[$index]
                    $likelyhoodIntegerKeyArray = $likelyhoodIntegerArray[$key]
                    if ((($likelyhoodIntegerArray.Length -ge $key) -and (-not [JR]::isNull($likelyhoodIntegerKeyArray[0])))) {
                        if ((($this.i_random -ge $likelyhoodIntegerKeyArray[0].intValue_0()) -and ($this.i_random -lt $likelyhoodIntegerKeyArray[1].intValue_0()))) {
                            $this.setLastKey_1($key)
                            break
                        }
                    }
                }
            }
            $this.visitor.visit_1($this)
        }
    }
}


