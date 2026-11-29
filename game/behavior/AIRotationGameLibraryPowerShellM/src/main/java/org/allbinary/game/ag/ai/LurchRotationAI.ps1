# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class LurchRotationAI : LurchAI {
    [object] $rotationAnimationInterface = $null

    [void] initFields_LurchRotationAI() {
    }
    [object] jinit_LurchRotationAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_LurchAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_LurchRotationAI()
        $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.rotationAnimationInterface = $rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0()
        $this.update_0()
        return $this
    }
    [void] reverse_0() {
        ([LurchAI]$this).reverse_0()
        $this.update_0()
    }
    [void] update_0() {
        if (([JR]::eq($this.currentRelativeAngle, 0))) {
            $rotationAnimationInterface_l = $this.rotationAnimationInterface
            $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
            $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.RIGHT_FRAME.intValue_0())
        } elseif (([JR]::eq($this.currentRelativeAngle, 180))) {
            $rotationAnimationInterface_l = $this.rotationAnimationInterface
            $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
            $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.LEFT_FRAME.intValue_0())
        }
    }
}


