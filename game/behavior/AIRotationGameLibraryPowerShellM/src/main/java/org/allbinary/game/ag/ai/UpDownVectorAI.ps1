# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class UpDownVectorAI : BasicAI {
    [object] $velocityInterface = $null
    [object] $index = 0

    [void] initFields_UpDownVectorAI() {
        $this.index = 0
    }
    [object] jinit_UpDownVectorAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_UpDownVectorAI()
        $velocityInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        $this.velocityInterface.getVelocityYBasicDecimalP_0().setint_1(0)
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $y = [JR]::imul($this.getOwnerLayerInterface_0().getHeight_0(), 270)
        if (($this.index -lt 5)) {
            $basicDecimal = $this.velocityInterface.getVelocityYBasicDecimalP_0()
            $basicDecimal.setint_1(0)
            $basicDecimal.addint_1($y)
            $this.index++
        } elseif (($this.index -lt 10)) {
            $basicDecimal = $this.velocityInterface.getVelocityYBasicDecimalP_0()
            $basicDecimal.setint_1(0)
            $basicDecimal.subtractint_1($y)
            $this.index++
        } else {
            $this.index = 0
            $this.processAI_1($allBinaryLayerManager)
        }
    }
}


