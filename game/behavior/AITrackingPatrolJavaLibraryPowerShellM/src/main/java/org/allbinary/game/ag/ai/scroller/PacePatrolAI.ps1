# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class PacePatrolAI : BasePatrolAI {
    static [string] $jinterfaces = ' TrackingEventListenerInterface '
    [object] $trackingList = $null
    [object] $firingDistance = 0
    [object] $isFollowLimitedByTerrain = $false

    [void] initFields_PacePatrolAI() {
        $this.isFollowLimitedByTerrain = $false
    }
    [object] jinit_PacePatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_PacePatrolAI()
        [TrackingEventHandler]::getInstance_0().addListenerInterface_1($this)
        $this.trackingList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $this.update_0()
        $direction = $this.setFiringDirectionForTargetIfInRange_0()
        $directionFactory = [DirectionFactory]::getInstance_0()
        if (([JR]::eq($direction, $directionFactory.LEFT))) {
            if (((-not [JR]::eq($this.lastKeyDirection, $this.keyDirection)) -or (-not $this.isFollowLimitedByTerrain))) {
                ([BasePatrolAI]$this).processKeyAI_1([Canvas]::LEFT)
            }
            $this.keyDirection = [Canvas]::LEFT
            $this.lastKeyDirection = $this.keyDirection
            $this.xTotalDistance = 0
            ([BasePatrolAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
        } elseif (([JR]::eq($direction, $directionFactory.RIGHT))) {
            if (((-not [JR]::eq($this.lastKeyDirection, $this.keyDirection)) -or (-not $this.isFollowLimitedByTerrain))) {
                ([BasePatrolAI]$this).processKeyAI_1([Canvas]::RIGHT)
            }
            $this.keyDirection = [Canvas]::RIGHT
            $this.lastKeyDirection = $this.keyDirection
            $this.xTotalDistance = 0
            ([BasePatrolAI]$this).processKeyAI_1([Canvas]::KEY_NUM1)
        } else {
            ([BasePatrolAI]$this).processKeyAI_1($this.keyDirection)
        }
    }
    [object] setFiringDirectionForTargetIfInRange_0() {
        $directionFactory = [DirectionFactory]::getInstance_0()
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $direction = $directionFactory.NOT_BORDERED_WITH
        $lastTrackingEvent = $null
        $lastTrackingLayerInterface = $null
        $directionCompositeInterface = $null
        $size = $this.trackingList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $lastTrackingEvent = $this.trackingList.get_1(0)
            $lastTrackingLayerInterface = $lastTrackingEvent.getLayerInterface_0()
            $x = $lastTrackingLayerInterface.getXP_0()
            $y = $lastTrackingLayerInterface.getYP_0()
            $yDistance = [JR]::i32([JR]::i32($ownerLayerInterface_l.getYP_0() - $y) - $ownerLayerInterface_l.getHeight_0())
            $xDistance = [JR]::i32([JR]::i32($ownerLayerInterface_l.getXP_0() - $x) - $ownerLayerInterface_l.getWidth_0())
            $absXDistance = [JMath]::abs_1($xDistance)
            $absYDistance = [JMath]::abs_1($yDistance)
            if (($absYDistance -le 100)) {
                if (($absXDistance -lt [JR]::idiv($this.getFiringDistance_0(), 2))) {
                    $directionCompositeInterface = $this.getOwnerLayerInterface_0()
                    if ((($xDistance -lt 0) -and ([JR]::eq($directionCompositeInterface.getDirection_0(), $directionFactory.RIGHT)))) {
                        $direction = $directionFactory.RIGHT
                    } elseif ((($xDistance -gt 0) -and ([JR]::eq($directionCompositeInterface.getDirection_0(), $directionFactory.LEFT)))) {
                        $direction = $directionFactory.LEFT
                    }
                }
            }
        }
        return $direction
        return $null
    }
    [void] disable_0() {
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onMovement_1($trackingEvent) {
        $this.trackingList.clear_0()
        $this.trackingList.add_1($trackingEvent)
    }
    [object] getFiringDistance_0() {
        return $this.firingDistance
        return $null
    }
    [void] setFiringDistance_1($firingDistance_l) {
        $this.firingDistance = $firingDistance_l
    }
}


