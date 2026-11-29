# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointLayer : AdvancedRTSGameLayer {

    [void] initFields_WaypointLayer() {
    }
    [object] jinit_WaypointLayer_10($remoteInfo_l, $parentLayer_l, $groupInterface_l, $rootName_l, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) {
        $this.jinit_AdvancedRTSGameLayer_18($remoteInfo_l, $parentLayer_l, [AdvancedRTSProperties]::createProperties_0(), $groupInterface_l, $rootName_l, $name, [Health]::new().jinit_Health_1(1000), [NullRTSFormInputFactory]::getInstance_0(), $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, [TileLayerPositionIntoViewPosition]::new().jinit_TileLayerPositionIntoViewPosition_0())
        $this.initFields_WaypointLayer()
        $this.setCollidableInferface_1([CollidableWaypointBehavior]::new().jinit_CollidableWaypointBehavior_1($true))
        $this.getWaypointBehavior_0().setWaypoint_1([Waypoint]::new().jinit_Waypoint_2($this, [AttackSound]::getInstance_0()))
        $this.setAnimationInterface_1($this.indexedButShouldBeRotationAnimationInterface)
        return $this
    }
    [void] construct_1($rtsPlayerLayerInterface) {
        $this.percentCompleteP = 100
        $this.initVisibility_1($rtsPlayerLayerInterface)
    }
    [void] paint_1($graphics) {
        if ($this.isVisible_0()) {
            ([AdvancedRTSGameLayer]$this).paint_1($graphics)
        }
    }
    [void] processTick_1($allBinaryLayerManager) {
        try {
            $this.indexedButShouldBeRotationAnimationInterface.nextFrame_0()
        } catch {
            $jcaughtN79848 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79848, [Exception])) {
                $e = $jcaughtN79848
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processTick', $e)
            } else {
                throw $jcaughtN79848
            }
        }
    }
    [void] damage_2($damage, $damageType) {
    }
    [object] getDamage_1($damageType) {
        return 0
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        ([AdvancedRTSGameLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            [WaypointCellPositionHistory]::getInstance_0().removeLayer_1($this)
        }
    }
    [object] getType_0() {
        return [WaypointLayer]::getStaticType_0()
        return $null
    }
    static [object] getStaticType_0() {
        return 4
        return $null
    }
    [object] isSelfUpgradeable_0() {
        return $false
        return $null
    }
}


