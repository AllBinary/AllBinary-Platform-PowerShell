# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class HorizontaRotationManeuverAI : BasicAI {
    static [string] $jinterfaces = ' ArtificialIntelligenceTransitionInterface '
    [object] $circularIndexUtil = $null
    [object] $currentSpeedDivisor = 0
    [object] $rotationAnimationInterface = $null
    [object] $baseVelocityInterface = $null
    [object] $velocityInterface = $null

    [void] initFields_HorizontaRotationManeuverAI() {
        $this.circularIndexUtil = [CircularIndexUtil]::createInstanceAt_2(10, [JInteger]::MAX_VALUE)
        $this.currentSpeedDivisor = 5
    }
    [object] jinit_HorizontaRotationManeuverAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_HorizontaRotationManeuverAI()
        $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.rotationAnimationInterface = $rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0()
        $velocityInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.baseVelocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        $this.velocityInterface = $this.baseVelocityInterface
        $rotationAnimationInterface_l = $this.rotationAnimationInterface
        $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
        $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.RIGHT_FRAME.intValue_0())
        return $this
    }
    [void] transition_0() {
        $rotationAnimationInterface_l = $this.rotationAnimationInterface
        $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
        $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.RIGHT_FRAME.intValue_0())
        $allbinaryLayer = $this.getOwnerLayerInterface_0()
        $allbinaryLayer.setPosition_3($allbinaryLayer.getXP_0(), 1, $allbinaryLayer.getZP_0())
    }
    [void] processAI_1($allBinaryLayerManager) {
        $rotationAnimationInterface_l = ($this.rotationAnimationInterface)
        $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
        $frame = $this.rotationAnimationInterface.getFrame_0()
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        if ((([JR]::i32($ownerLayerInterface_l.getXP_0() - $ownerLayerInterface_l.getWidth_0()) -le 0) -and ($frame -eq $angleIncrementInfo.LEFT_FRAME.intValue_0()))) {
            $this.reverse_0()
            $this.drop_0()
        }
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if ((([JR]::i32($ownerLayerInterface_l.getX2_0() + $ownerLayerInterface_l.getWidth_0()) -gt $displayInfo.getLastWidth_0()) -and ($frame -eq $angleIncrementInfo.RIGHT_FRAME.intValue_0()))) {
            $this.reverse_0()
            $this.accelerate_0()
            $this.drop_0()
        }
        $index = $this.circularIndexUtil.getIndex_0()
        if (((($index % $this.currentSpeedDivisor) -eq 0) -and (($index % 2) -eq 0))) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::UP)
            $this.velocityInterface.limitMaxXYVelocity_1([JR]::idiv($this.velocityInterface.getMaxForwardVelocity_0(), $this.currentSpeedDivisor))
        }
        $this.circularIndexUtil.next_0()
        if (($frame -eq $angleIncrementInfo.LEFT_FRAME.intValue_0())) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM0)
        } elseif (($frame -eq $angleIncrementInfo.RIGHT_FRAME.intValue_0())) {
            ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_POUND)
        }
    }
    [void] reverse_0() {
        $rotationAnimationInterface_l = $this.rotationAnimationInterface
        $angleIncrementInfo = $rotationAnimationInterface_l.getAngleInfoP_0().getAngleIncrementInfo_0()
        $frame = $this.rotationAnimationInterface.getFrame_0()
        if (($frame -eq $angleIncrementInfo.LEFT_FRAME.intValue_0())) {
            $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.RIGHT_FRAME.intValue_0())
            $this.baseVelocityInterface.zero_0()
        } elseif (($frame -eq $angleIncrementInfo.RIGHT_FRAME.intValue_0())) {
            $rotationAnimationInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.LEFT_FRAME.intValue_0())
            $this.baseVelocityInterface.zero_0()
        }
    }
    [void] accelerate_0() {
        if (($this.currentSpeedDivisor -gt 1)) {
            $this.currentSpeedDivisor--
        }
    }
    [void] drop_0() {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $y = $ownerLayerInterface_l.getYP_0()
        if (([JR]::i32($ownerLayerInterface_l.getY2_0() + $ownerLayerInterface_l.getHeight_0()) -gt $displayInfo.getLastHeight_0())) {
            $y = 0
        } else {
            $y = [JR]::i32($y + [JR]::i32($ownerLayerInterface_l.getHeight_0() + 1))
        }
        $ownerLayerInterface_l.setPosition_3($ownerLayerInterface_l.getXP_0(), $y, $ownerLayerInterface_l.getZP_0())
    }
    [object] getId_0() {
        return [ArtificialIntelligence]::AI_ID
        return $null
    }
}


