# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class ScrollOverAtHalfAI : BasicAI {

    [void] initFields_ScrollOverAtHalfAI() {
    }
    [object] jinit_ScrollOverAtHalfAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_ScrollOverAtHalfAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $x = $ownerLayerInterface_l.getXP_0()
        $y = $ownerLayerInterface_l.getYP_0()
        $halfWidth = $ownerLayerInterface_l.getHalfWidth_0()
        $halfHeight = $ownerLayerInterface_l.getHalfHeight_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (($x -gt [JR]::i32($displayInfo.getLastWidth_0() - $halfWidth))) {
            $ownerLayerInterface_l.setPosition_3([JR]::i32($halfWidth + 1), $y, $ownerLayerInterface_l.getZP_0())
        }
        if (($y -gt [JR]::i32($displayInfo.getLastHeight_0() - $halfHeight))) {
            $ownerLayerInterface_l.setPosition_3($x, [JR]::i32($halfHeight + 1), $ownerLayerInterface_l.getZP_0())
        }
        if (($x -lt [JR]::i32(-$halfWidth))) {
            $ownerLayerInterface_l.setPosition_3([JR]::i32($displayInfo.getLastWidth_0() - $halfWidth), $y, $ownerLayerInterface_l.getZP_0())
        }
        if (($y -lt [JR]::i32(-$halfHeight))) {
            $ownerLayerInterface_l.setPosition_3($x, [JR]::i32($displayInfo.getLastHeight_0() - $halfHeight), $ownerLayerInterface_l.getZP_0())
        }
    }
}


