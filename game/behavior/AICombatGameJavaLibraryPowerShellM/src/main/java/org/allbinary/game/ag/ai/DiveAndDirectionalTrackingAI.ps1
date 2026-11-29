# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class DiveAndDirectionalTrackingAI : BasicAI {
    static [string] $jinterfaces = ' TrackingEventListenerInterface DestroyedEventListenerInterface '
    [object] $mathUtil = $null
    [object] $directionFactory = $null
    [object] $gameTickTimeDelayHelper = $null
    [object] $timeDelayHelper = $null
    [object] $list = $null
    [object] $directionalInterface = $null
    [object] $velocityInterface = $null
    [object] $directionToKeyMap = $null
    [object] $initialDropped = $false
    [object] $diveP = $false
    [object] $directionOfTarget = $null
    [object] $MIN_DISTANCE = 0
    [object] $lastTrackingLayerInterface = $null
    [object] $artificialIntelligenceInterface = $null
    [object] $aiVistor = $null
    [object] $lastDirection = $null

    [void] initFields_DiveAndDirectionalTrackingAI() {
        $this.mathUtil = [MathUtil]::getInstance_0()
        $this.directionFactory = [DirectionFactory]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(500)
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.directionToKeyMap = [int[]]@([Canvas]::LEFT, [Canvas]::DOWN, [Canvas]::UP, [Canvas]::RIGHT)
        $this.directionOfTarget = [Direction]::getInstance_1(0)
        $this.MIN_DISTANCE = 40
        $this.lastTrackingLayerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
        $this.lastDirection = [DirectionFactory]::getInstance_0().NO_DIRECTION
    }
    [object] jinit_DiveAndDirectionalTrackingAI_4($ownerLayerInterface_l, $artificialIntelligenceInterface_l, $gameInput_l, $visitor) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_DiveAndDirectionalTrackingAI()
        $this.aiVistor = $visitor
        $this.artificialIntelligenceInterface = $artificialIntelligenceInterface_l
        $directionalCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.directionalInterface = $directionalCompositeInterface.getDirectionalInterface_0()
        $velocityInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $this.velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        [DestroyedEventHandler]::getInstance_0().addListenerInterface_1($this)
        $this.init_0()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        if ($this.isBeyondTarget_0()) {
            $this.init_0()
            $this.velocityInterface.zero_0()
        }
        if ((-not $this.diveP)) {
            $this.target_1($allBinaryLayerManager)
        } else {
            $this.dive_0()
            $this.attack_0()
        }
        $this.list.clear_0()
    }
    [void] init_0() {
        $this.diveP = $false
        $this.directionOfTarget = [DirectionFactory]::getInstance_0().NOT_BORDERED_WITH
        [TrackingEventHandler]::getInstance_0().addListenerInterface_1($this)
    }
    [void] target_1($allBinaryLayerManager) {
        if (($this.list.size_0() -eq 0)) {
            return
        }
        $lastTrackingEvent = $this.list.removeAt_1(0)
        $this.lastTrackingLayerInterface = $lastTrackingEvent.getLayerInterface_0()
        $layerInterface = $this.lastTrackingLayerInterface
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $groupArray = $layerInterface.getGroupInterface_0()
        $ownerGroupArray = $ownerLayerInterface_l.getGroupInterface_0()
        if (([JR]::eq($groupArray, $ownerGroupArray))) {
            return
        }
        $x = $this.lastTrackingLayerInterface.getXP_0()
        $y = $this.lastTrackingLayerInterface.getYP_0()
        $yDistance = [JR]::i32([JR]::i32($ownerLayerInterface_l.getYP_0() - $y) - $ownerLayerInterface_l.getHeight_0())
        $xDistance = [JR]::i32([JR]::i32($ownerLayerInterface_l.getXP_0() - $x) - $ownerLayerInterface_l.getWidth_0())
        $directionFactory_l = [DirectionFactory]::getInstance_0()
        if (($this.mathUtil.abs_1($yDistance) -gt $this.mathUtil.abs_1($xDistance))) {
            if (($yDistance -gt $this.MIN_DISTANCE)) {
                $this.directionOfTarget = $directionFactory_l.UP
            } elseif (($yDistance -lt [JR]::i32(-$this.MIN_DISTANCE))) {
                $this.directionOfTarget = $directionFactory_l.DOWN
            }
        } else {
            if (($xDistance -gt $this.MIN_DISTANCE)) {
                $this.directionOfTarget = $directionFactory_l.LEFT
            } elseif (($xDistance -lt [JR]::i32(-$this.MIN_DISTANCE))) {
                $this.directionOfTarget = $directionFactory_l.RIGHT
            }
        }
        if (((-not $this.initialDropped) -and (-not [JR]::eq($this.directionOfTarget, $directionFactory_l.NOT_BORDERED_WITH)))) {
            $this.drop_0()
        }
        if ($this.initialDropped) {
            if ((([JR]::eq($this.directionOfTarget, $directionFactory_l.UP)) -or ([JR]::eq($this.directionOfTarget, $directionFactory_l.DOWN)))) {
                $this.verticalTargeting_1($x)
            } elseif ((([JR]::eq($this.directionOfTarget, $directionFactory_l.LEFT)) -or ([JR]::eq($this.directionOfTarget, $directionFactory_l.RIGHT)))) {
                $this.horizontalTargeting_1($y)
            } else {
                $this.artificialIntelligenceInterface.processAI_1($allBinaryLayerManager)
            }
        }
    }
    [void] verticalTargeting_1($x) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        if (($ownerLayerInterface_l.getXP_0() -lt $x)) {
            $this.moveRight_0()
        }
        if (($ownerLayerInterface_l.getXP_0() -gt $x)) {
            $this.moveLeft_0()
        }
        if ((($ownerLayerInterface_l.getXP_0() -gt [JR]::i32($x - 3)) -and ($ownerLayerInterface_l.getXP_0() -lt [JR]::i32($x + 3)))) {
            $this.setDive_0()
        }
    }
    [void] horizontalTargeting_1($y) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        if (($ownerLayerInterface_l.getYP_0() -lt $y)) {
            $this.moveDown_0()
        }
        if (($ownerLayerInterface_l.getYP_0() -gt $y)) {
            $this.moveUp_0()
        }
        if ((($ownerLayerInterface_l.getYP_0() -gt [JR]::i32($y - 3)) -and ($ownerLayerInterface_l.getYP_0() -lt [JR]::i32($y + 3)))) {
            $this.setDive_0()
        }
    }
    [void] setDive_0() {
        $this.diveP = $true
        $this.velocityInterface.zero_0()
        [TrackingEventHandler]::getInstance_0().removeListener_1($this)
    }
    [void] moveRight_0() {
        $this.setLastDirection_1($this.directionFactory.RIGHT)
        $this.directionalInterface.setFrameByDirection_1($this.lastDirection)
        $this.aiVistor.visit_1($this)
    }
    [void] moveLeft_0() {
        $this.setLastDirection_1($this.directionFactory.LEFT)
        $this.directionalInterface.setFrameByDirection_1($this.lastDirection)
        $this.aiVistor.visit_1($this)
    }
    [void] moveDown_0() {
        $this.setLastDirection_1($this.directionFactory.DOWN)
        $this.directionalInterface.setFrameByDirection_1($this.lastDirection)
        $this.aiVistor.visit_1($this)
    }
    [void] moveUp_0() {
        $this.setLastDirection_1($this.directionFactory.UP)
        $this.directionalInterface.setFrameByDirection_1($this.lastDirection)
        $this.aiVistor.visit_1($this)
    }
    [void] dive_0() {
        $this.directionalInterface.setFrameByDirection_1($this.directionOfTarget)
        $this.aiVistor.visit_1($this)
    }
    [void] attack_0() {
        ([BasicAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
    }
    [void] drop_0() {
        if ($this.timeDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            $this.initialDropped = $true
            $this.aiVistor.visit_1($this)
        }
    }
    [object] isBeyondTarget_0() {
        if (([JR]::eq($this.directionOfTarget, $this.directionFactory.DOWN))) {
            if (($this.getOwnerLayerInterface_0().getYP_0() -gt [JR]::i32($this.lastTrackingLayerInterface.getYP_0() + $this.MIN_DISTANCE))) {
                return $true
            } else {
                return $false
            }
        } elseif (([JR]::eq($this.directionOfTarget, $this.directionFactory.UP))) {
            if (($this.getOwnerLayerInterface_0().getYP_0() -lt [JR]::i32($this.lastTrackingLayerInterface.getYP_0() + $this.MIN_DISTANCE))) {
                return $true
            } else {
                return $false
            }
        } elseif (([JR]::eq($this.directionOfTarget, $this.directionFactory.RIGHT))) {
            if (($this.getOwnerLayerInterface_0().getXP_0() -gt [JR]::i32($this.lastTrackingLayerInterface.getXP_0() + $this.MIN_DISTANCE))) {
                return $true
            } else {
                return $false
            }
        } elseif (([JR]::eq($this.directionOfTarget, $this.directionFactory.LEFT))) {
            if (($this.getOwnerLayerInterface_0().getXP_0() -lt [JR]::i32($this.lastTrackingLayerInterface.getXP_0() + $this.MIN_DISTANCE))) {
                return $true
            } else {
                return $false
            }
        } else {
            return $false
        }
        return $null
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onMovement_1($trackingEvent) {
        $this.list.add_1($trackingEvent)
    }
    [void] onDestroyed_1($destroyedEvent) {
        if (([JR]::eq($this.getOwnerLayerInterface_0(), $destroyedEvent.getLayerInterface_0()))) {
            [TrackingEventHandler]::getInstance_0().removeListener_1($this)
            [DestroyedEventHandler]::getInstance_0().removeListener_1($this)
        }
    }
    [void] setLastDirection_1($lastDirection_l) {
        $this.lastDirection = $lastDirection_l
        $value = $this.getLastDirection_0().getValue_0()
        if (($value -lt 4)) {
            ([BasicAI]$this).setLastKey_1($this.directionToKeyMap[$value])
        }
    }
    [void] setLastKey_1($lastKey_l) {
        ([BasicAI]$this).setLastKey_1($lastKey_l)
        if (([JR]::eq($this.getLastKey_0(), [Canvas]::LEFT))) {
            $this.lastDirection = [DirectionFactory]::getInstance_0().LEFT
        } elseif (([JR]::eq($this.getLastKey_0(), [Canvas]::DOWN))) {
            $this.lastDirection = [DirectionFactory]::getInstance_0().DOWN
        } elseif (([JR]::eq($this.getLastKey_0(), [Canvas]::UP))) {
            $this.lastDirection = [DirectionFactory]::getInstance_0().UP
        } elseif (([JR]::eq($this.getLastKey_0(), [Canvas]::RIGHT))) {
            $this.lastDirection = [DirectionFactory]::getInstance_0().RIGHT
        }
    }
    [object] getLastDirection_0() {
        return $this.lastDirection
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicAI]$this).toString_0())
        $stringBuffer.append_1(' LastDirection: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getLastDirection_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


