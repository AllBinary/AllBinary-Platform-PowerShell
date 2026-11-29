# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical

class LurchAI : BasicAI {
    [object] $currentRelativeAngle = 0
    [object] $currentSpeed = 0

    [void] initFields_LurchAI() {
        $this.currentRelativeAngle = 0
    }
    [object] jinit_LurchAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_LurchAI()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if (($this.currentSpeed -eq [JR]::i32(-1))) {
            $this.currentSpeed = 5
        } else {
            $this.currentSpeed = [JR]::i32(-1)
        }
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $x = $ownerLayerInterface_l.getXP_0()
        if (([JR]::i32($ownerLayerInterface_l.getXP_0() - $this.currentSpeed) -le 0)) {
            $this.reverse_0()
            $this.drop_0()
        }
        if (([JR]::i32($ownerLayerInterface_l.getX2_0() + $this.currentSpeed) -gt [DisplayInfoSingleton]::getInstance_0().getLastWidth_0())) {
            $this.reverse_0()
            $this.accelerate_0()
            $this.drop_0()
        }
        if (($this.currentRelativeAngle -eq 0)) {
            $x = [JR]::i32($x + $this.currentSpeed)
        } elseif (($this.currentRelativeAngle -eq 180)) {
            $x = [JR]::i32($x - $this.currentSpeed)
        }
        $ownerLayerInterface_l.setPosition_3($x, $ownerLayerInterface_l.getYP_0(), $ownerLayerInterface_l.getZP_0())
        if (($this.currentRelativeAngle -eq 0)) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM0)
        } elseif (($this.currentRelativeAngle -eq 180)) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_POUND)
        }
    }
    [void] reverse_0() {
        if (($this.currentRelativeAngle -eq 180)) {
            $this.currentRelativeAngle = 0
        } elseif (($this.currentRelativeAngle -eq 0)) {
            $this.currentRelativeAngle = 180
        }
    }
    [void] accelerate_0() {
        if (($this.currentSpeed -lt 20)) {
            $this.currentSpeed++
        }
    }
    [void] drop_0() {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $y = $ownerLayerInterface_l.getYP_0()
        if (([JR]::i32($ownerLayerInterface_l.getY2_0() + $ownerLayerInterface_l.getHeight_0()) -gt [DisplayInfoSingleton]::getInstance_0().getLastHeight_0())) {
            $y = 0
        } else {
            $y = [JR]::i32($y + [JR]::i32($ownerLayerInterface_l.getHeight_0() + 1))
        }
        $ownerLayerInterface_l.setPosition_3($ownerLayerInterface_l.getXP_0(), $y, $ownerLayerInterface_l.getZP_0())
    }
}


