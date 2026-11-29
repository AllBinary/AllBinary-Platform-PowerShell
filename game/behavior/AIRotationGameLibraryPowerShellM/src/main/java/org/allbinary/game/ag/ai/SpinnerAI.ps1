# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class SpinnerAI : BasicAI {
    [object] $isEven = $false
    [object] $direction = $null

    [void] initFields_SpinnerAI() {
    }
    [object] jinit_SpinnerAI_3($direction_l, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_SpinnerAI()
        $this.direction = $direction_l
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if ($this.isEven) {
            ([BasicAI]$this).processKeyAI_1($this.direction[0])
            $this.isEven = $false
        } else {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
            $this.isEven = $true
        }
    }
}


