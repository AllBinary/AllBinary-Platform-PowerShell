# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class StopAtEdgeAI : BasicAI {

    [void] initFields_StopAtEdgeAI() {
    }
    [object] jinit_StopAtEdgeAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_StopAtEdgeAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $velocityInterfaceCompositeInterface = ($ownerLayerInterface_l)
        $velocityProperties = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        $x = $ownerLayerInterface_l.getXP_0()
        $y = $ownerLayerInterface_l.getYP_0()
        $x2 = $ownerLayerInterface_l.getX2_0()
        $y2 = $ownerLayerInterface_l.getY2_0()
        $width = $ownerLayerInterface_l.getWidth_0()
        $height = $ownerLayerInterface_l.getHeight_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (([JR]::i32($x2 + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) -gt $displayInfo.getLastWidth_0())) {
            $ownerLayerInterface_l.setPosition_3([JR]::i32($displayInfo.getLastWidth_0() - $width), $y, $ownerLayerInterface_l.getZP_0())
            $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
        }
        if (([JR]::i32($y2 + $velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) -gt $displayInfo.getLastHeight_0())) {
            $ownerLayerInterface_l.setPosition_3($x, [JR]::i32($displayInfo.getLastHeight_0() - $height), $ownerLayerInterface_l.getZP_0())
            $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
        }
        if (([JR]::i32($x + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) -lt 0)) {
            $ownerLayerInterface_l.setPosition_3(0, $y, $ownerLayerInterface_l.getZP_0())
            $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
        }
        if (([JR]::i32($y + $velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) -lt 0)) {
            $ownerLayerInterface_l.setPosition_3($x, 0, $ownerLayerInterface_l.getZP_0())
            $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
        }
    }
}


