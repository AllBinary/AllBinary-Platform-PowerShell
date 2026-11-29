# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class ScrollOverAtEndAI : BasicAI {

    [void] initFields_ScrollOverAtEndAI() {
    }
    [object] jinit_ScrollOverAtEndAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_ScrollOverAtEndAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $x = $ownerLayerInterface_l.getXP_0()
        $y = $ownerLayerInterface_l.getYP_0()
        $width = $ownerLayerInterface_l.getWidth_0()
        $height = $ownerLayerInterface_l.getHeight_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (($x -gt $displayInfo.getLastWidth_0())) {
            $ownerLayerInterface_l.setPosition_3(0, $y, $ownerLayerInterface_l.getZP_0())
        }
        if (($y -gt $displayInfo.getLastHeight_0())) {
            $ownerLayerInterface_l.setPosition_3($x, 0, $ownerLayerInterface_l.getZP_0())
        }
        if (($x -lt [JR]::i32(-$width))) {
            $ownerLayerInterface_l.setPosition_3([JR]::i32($displayInfo.getLastWidth_0() - $width), $y, $ownerLayerInterface_l.getZP_0())
        }
        if (($y -lt [JR]::i32(-$height))) {
            $ownerLayerInterface_l.setPosition_3($x, [JR]::i32($displayInfo.getLastHeight_0() - $height), $ownerLayerInterface_l.getZP_0())
        }
    }
}


