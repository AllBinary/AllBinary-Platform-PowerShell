# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class BasePatrolAI : BasicAI {
    [object] $maxDistance = $null
    [object] $currentDistance = 0
    [object] $xTotalDistance = 0
    [object] $lastKeyDirection = 0
    [object] $keyDirection = 0
    static [object] $MAX_DISTANCE = $null
    static [object] $DIRECTION_ARRAY = $null
    static [object] $FIRING_DISTANCE = $null
    static [object] $SPEED = $null

    static BasePatrolAI() {
        [BasePatrolAI]::MAX_DISTANCE = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2)
        [BasePatrolAI]::DIRECTION_ARRAY = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(3)
        [BasePatrolAI]::FIRING_DISTANCE = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(4)
        [BasePatrolAI]::SPEED = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(5)
    }

    [void] initFields_BasePatrolAI() {
        $this.lastKeyDirection = [Canvas]::RIGHT
        $this.keyDirection = [Canvas]::RIGHT
    }
    [object] jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_BasePatrolAI()
        $this.maxDistance = $hashtable.get_1([BasePatrolAI]::MAX_DISTANCE)
        $this.currentDistance = $this.maxDistance.intValue_0()
        return $this
    }
    [void] update_0() {
        $this.updateTotalDistance_0()
        $this.changeDirectionIfReachedPacingAreaMax_0()
    }
    [void] updateTotalDistance_0() {
        $velocityInterfaceCompositeInterface = $this.getOwnerLayerInterface_0()
        $velocityProperties = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        $this.xTotalDistance = [JR]::i32($this.xTotalDistance + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0())
    }
    [void] changeDirectionIfReachedPacingAreaMax_0() {
        $mathUtil = [MathUtil]::getInstance_0()
        $totalDistance = $mathUtil.abs_1($this.xTotalDistance)
        if (($totalDistance -gt $this.currentDistance)) {
            $this.nextDirection_0()
        }
    }
    [void] nextDirection_0() {
        if (([JR]::eq($this.lastKeyDirection, [Canvas]::LEFT))) {
            $this.keyDirection = [Canvas]::RIGHT
            $this.lastKeyDirection = $this.keyDirection
            $this.xTotalDistance = 0
        } elseif (([JR]::eq($this.lastKeyDirection, [Canvas]::RIGHT))) {
            $this.keyDirection = [Canvas]::LEFT
            $this.lastKeyDirection = $this.keyDirection
            $this.xTotalDistance = 0
        }
    }
    [void] disable_0() {
    }
}


