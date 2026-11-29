# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

class BuildingLayer : AdvancedRTSGameLayer {
    static [string] $jinterfaces = ' RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface '
    [object] $buildingLevelCost = 0
    [object] $productivity = 0
    [object] $efficiency = 0
    [object] $efficiencyPerLevel = 0
    [object] $trackingEvent = $null
    [object] $damageFloaters = $null
    [object] $damageFloatersPaintableInterface = $null
    [object] $healthBar = $null
    [object] $pathsHashtable = $null
    [object] $local = $false
    [object] $timeDelayHelper = $null

    [void] initFields_BuildingLayer() {
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(3000)
    }
    static [object] createSimulated_0() {
        $nullAnimationInterfaceFactoryInterface = [NullAnimationFactory]::getFactoryInstance_0()
        $nullIndexedAnimationInterfaceFactoryInterface = [NullIndexedAnimationFactory]::getFactoryInstance_0()
        return [BuildingLayer]::new().jinit_BuildingLayer_17([RemoteInfo]::REMOTE_INFO, [SimulatedBuildingPropertiesFactory]::getInstance_0(), [AdvancedRTSProperties]::createPropertiesSimulated_0(), [GroupFactory]::getInstance_0().NULL_GROUP_ARRAY, [StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING, [Health]::NULL_HEALTH, [NullRTSFormInputFactory]::getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, [NullIndexedAnimationFactory]::getFactoryInstance_0(), [RectangleFactory]::SINGLETON, 0, 0)
        return $null
    }
    [object] jinit_BuildingLayer_17($remoteInfo_l, $buildingPropertiesFactory, $advancedRTSProperties, $groupInterface_l, $rootName_l, $name, $healthInterface_l, $rtsFormInput_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) {
        $this.jinit_AdvancedRTSGameLayer_18($remoteInfo_l, [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER, $advancedRTSProperties, $groupInterface_l, $rootName_l, $name, $healthInterface_l, $rtsFormInput_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, [TileLayerPositionIntoViewPosition]::new().jinit_TileLayerPositionIntoViewPosition_0())
        $this.initFields_BuildingLayer()
        $this.setCollidableInferface_1([CollidableRTSBehavior]::new().jinit_CollidableRTSBehavior_1($true))
        $this.getWaypointBehavior_0().setWaypoint_1([Waypoint]::new().jinit_Waypoint_2($this, [SelectSound]::getInstance_0()))
        $this.damageFloaters = $buildingPropertiesFactory.getDamageFloaters_1($this)
        $this.damageFloatersPaintableInterface = $buildingPropertiesFactory.damageFloatersPaintableInterface
        $this.healthBar = $buildingPropertiesFactory.getHealthBar_1($this)
        $this.pathsHashtable = $buildingPropertiesFactory.getHashtable_0()
        $this.setMaxLevel_1(30)
        $this.setProductivity_1(1)
        $this.setEfficiency_1($this.calculateEfficiency_0())
        $this.efficiencyPerLevel = $buildingPropertiesFactory.getEfficiencyPerLevel_1($this)
        $this.efficiency = $this.efficiencyPerLevel
        $this.generateMoveOutOfBuildAreaPaths_0()
        $this.trackingEvent = $buildingPropertiesFactory.getTrackingEvent_1($this)
        return $this
    }
    [void] initVisibility_1($rtsPlayerLayerInterface) {
        $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface
        if ($advancedRTSPlayerLayerInterface.isLocalPlayer_0()) {
            $this.local = $true
            $this.addVisibility_0()
        } else {
            $this.local = $false
        }
        ([AdvancedRTSGameLayer]$this).initVisibility_1($rtsPlayerLayerInterface)
    }
    [void] construct_1($rtsPlayerLayerInterface) {
        ([AdvancedRTSGameLayer]$this).construct_1($rtsPlayerLayerInterface)
        [TrackingEventHandler]::getInstance_0().addListenerInterface_1($this)
    }
    [void] onMovement_1($trackingEvent_l) {
        try {
            $layerInterface = $trackingEvent_l.getLayerInterface_0()
            if ((-not [JR]::eq($layerInterface.getGroupInterface_0()[0], $this.getGroupInterface_0()[0]))) {
                $layerInterface.onMovementFound_1($this.trackingEvent)
            }
        } catch {
            $jcaughtN87509 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87509, [Exception])) {
                $e = $jcaughtN87509
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onMovement', $e)
            } else {
                throw $jcaughtN87509
            }
        }
    }
    [void] processBuiltTick_1($allBinaryLayerManager) {
        if ($this.getHealthInterface_0().isDamaged_0()) {
            $this.setAnimationInterface_1($this.destroyAnimationInterface)
        }
        if ((-not $this.getHealthInterface_0().isAlive_0())) {
            if ($this.isReadyForExplosion_0()) {
                $currentFrame = $this.destroyAnimationInterface.getFrame_0()
                $size = [JR]::i32($this.destroyAnimationInterface.getSize_0() - 1)
                if ((($currentFrame -eq $size) -and (-not $this.timeDelayHelper.isTimeTNT_0()))) {
                    if ((-not $this.getHealthInterface_0().isAlive_0())) {
                        $this.setDestroyed_1($true)
                    }
                } else {
                    $this.destroyAnimationInterface.nextFrame_0()
                }
            } else {
                $this.setAnimationInterface_1($this.destroyAnimationInterface)
                [SecondaryPlayerQueueFactory]::getInstance_0().add_1([ExplosionBasicSound]::getInstance_0())
                $this.shakeListener.onSmallShakeEvent_0()
                $this.vibration.vibrate_3($this.duration, 0, 0)
                $this.timeDelayHelper.setStartTimeTNT_0()
                $this.setReadyForExplosion_1($true)
            }
        } else {
            ([AdvancedRTSGameLayer]$this).processBuiltTick_1($allBinaryLayerManager)
        }
        $this.indexedButShouldBeRotationAnimationInterface.nextFrame_0()
    }
    [object] calculateEfficiency_0() {
        return $this.efficiencyPerLevel
        return $null
    }
    [object] getCost_0() {
        $total = [RTSLayerUtil]::getInstance_0().getCostExponential_1([long](([JR]::imul($this.getLevel_0(), $this.getBuildingLevelCost_0()))))
        return [JR]::i32($total)
        return $null
    }
    [object] getDowngradeCost_0() {
        $downgradeCost = [RTSLayerUtil]::getInstance_0().getCostExponential_1([long](([JR]::imul(([JR]::i32($this.getLevel_0() - 1)), $this.getBuildingLevelCost_0()))))
        $this.logUtil.putF_3(('Cost: ' + [JR]::str($downgradeCost)), $this, 'getDowngradeCost')
        return [JR]::idiv([JR]::imul([JR]::i32($downgradeCost), 9), 10)
        return $null
    }
    [object] getUpgradeCost_0() {
        $upgradeCost = [RTSLayerUtil]::getInstance_0().getCostExponential_1([long](([JR]::imul(([JR]::i32($this.getLevel_0() + 1)), $this.getBuildingLevelCost_0()))))
        return [JR]::i32($upgradeCost)
        return $null
    }
    [void] downgrade_0() {
        ([AdvancedRTSGameLayer]$this).downgrade_0()
        $this.setProductivity_1([JR]::i32($this.getProductivity_0() - 1))
        $this.setEfficiency_1([JR]::i32($this.getEfficiency_0() - $this.calculateEfficiency_0()))
        $this.getHealthInterface_0().setMaxHealth_1([JR]::i32($this.getHealthInterface_0().getMaxHealth_0() - ([JR]::imul(([JR]::i32($this.getLevel_0() + 1)), 100))))
    }
    [void] upgrade_0() {
        ([AdvancedRTSGameLayer]$this).upgrade_0()
        $this.setProductivity_1([JR]::i32($this.getProductivity_0() + 1))
        $this.setEfficiency_1([JR]::i32($this.getEfficiency_0() + $this.calculateEfficiency_0()))
        $this.getHealthInterface_0().setMaxHealth_1([JR]::i32($this.getHealthInterface_0().getMaxHealth_0() + ([JR]::imul($this.getLevel_0(), 100))))
    }
    [object] getBuildingLevelCost_0() {
        return $this.buildingLevelCost
        return $null
    }
    [void] setBuildingLevelCost_1($buildingLevelCost_l) {
        $this.buildingLevelCost = $buildingLevelCost_l
    }
    [object] getProductivity_0() {
        return $this.productivity
        return $null
    }
    [void] setProductivity_1($productivity_l) {
        $this.productivity = $productivity_l
    }
    [object] getEfficiency_0() {
        return $this.efficiency
        return $null
    }
    [void] setEfficiency_1($efficiency_l) {
        $this.efficiency = $efficiency_l
    }
    [void] generateMoveOutOfBuildAreaPaths_0() {
        $occupyList = $this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        $surroundList = $this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        $NO_DIRECTION = [DirectionFactory]::getInstance_0().NO_DIRECTION
        $geographicMapDirectionUtil = [GeographicMapDirectionUtil]::getInstance_0()
        $pathsList = $null
        $occupyGeographicMapCellPosition = $null
        $surroundGeographicMapCellPosition = $null
        $list = $null
        $index2 = [JR]::i32($occupyList.size_0() - 1)
        for (; ($index2 -ge 0); $index2--) {
            $pathsList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $occupyGeographicMapCellPosition = $occupyList.get_1($index2)
            $index = [JR]::i32($surroundList.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $surroundGeographicMapCellPosition = $surroundList.get_1($index)
                if ((-not [JR]::eq($geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition_2($surroundGeographicMapCellPosition, $occupyGeographicMapCellPosition), $NO_DIRECTION))) {
                    $list = [BasicArrayListS]::new().jinit_BasicArrayListS_1(1)
                    $list.add_1($surroundGeographicMapCellPosition)
                    $pathsList.add_1($list)
                }
            }
            $this.pathsHashtable.put_2($occupyGeographicMapCellPosition, $pathsList)
        }
    }
    [object] getMoveOutOfBuildAreaPath_1($geographicMapCellPosition) {
        $pathsList = $this.pathsHashtable.get_1($geographicMapCellPosition)
        return $pathsList
        return $null
    }
    [object] getEndGeographicMapCellPositionList_0() {
        return $this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        return $null
    }
    [object] shouldHandleStartSameAsEnd_0() {
        return $false
        return $null
    }
    [void] paint_1($graphics) {
        if ($this.isVisible_0()) {
            ([AdvancedRTSGameLayer]$this).paint_1($graphics)
            $this.damageFloatersPaintableInterface.paint_1($graphics)
            $this.healthBar.paint_1($graphics)
        }
    }
    [void] damage_2($damage, $damageType) {
        ([AdvancedRTSGameLayer]$this).damage_2($damage, $damageType)
        $this.damageFloaters.add_1($damage)
        if (($damage -gt 0)) {
            $this.getHealthInterface_0().damage_1($damage)
        }
    }
    [object] getDamage_1($damageType) {
        return 0
        return $null
    }
    [void] addVisibility_0() {
        $geographicMapCellPositionArea = $this.geographicMapCellPositionAreaBase
        $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        [VisibleCellPositionsSingleton]::getInstance_0().addStationaryCellPositions_1($occupyList)
        $surroundList = $geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
        [VisibleCellPositionsSingleton]::getInstance_0().addStationaryCellPositions_1($surroundList)
    }
    [void] removeVisibility_0() {
        $occupyList = $this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        [VisibleCellPositionsSingleton]::getInstance_0().removeStationaryCellPositions_1($occupyList)
        $surroundList = $this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        [VisibleCellPositionsSingleton]::getInstance_0().removeStationaryCellPositions_1($surroundList)
    }
    [void] setDestroyed_1($destroyed_l) {
        ([AdvancedRTSGameLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            [DropCellPositionHistory]::getInstance_0().removeAll_1($this)
            [TrackingEventHandler]::getInstance_0().removeListener_1($this)
            if ($this.local) {
                $this.removeVisibility_0()
            }
            if ((-not $this.getHealthInterface_0().isAlive_0())) {
                $damage = $this.getHealthInterface_0().getMaxHealth_0()
                if (($damage -gt 10)) {
                    [SecondaryPlayerQueueFactory]::getInstance_0().add_1([ExplosionBasicSound]::getInstance_0())
                    if (($damage -lt 100)) {
                        $this.shakeListener.onSmallShakeEvent_0()
                        $this.vibration.vibrate_3($this.duration, 0, 0)
                    } elseif (($damage -lt 1000)) {
                        $this.shakeListener.onMediumShakeEvent_0()
                        $this.vibration.vibrate_3(($this.duration * 2), 0, 0)
                    } elseif (($damage -lt 3000)) {
                        $this.shakeListener.onLargeShakeEvent_0()
                        $this.vibration.vibrate_3(($this.duration * 4), 0, 0)
                    }
                }
            }
        }
    }
    [object] createHudPaintable_0() {
        $buildingInfoHudPaintable = [BuildingInfoHudPaintable]::getInstance_0()
        $buildingInfoHudPaintable.setBasicColorP_1($this.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        $buildingInfoHudPaintable.setRtsLayer_1($this)
        return $buildingInfoHudPaintable
        return $null
    }
    [object] getHudPaintable_0() {
        $buildingInfoHudPaintable = [BuildingInfoHudPaintable]::getInstance_0()
        return $buildingInfoHudPaintable
        return $null
    }
    [object] getType_0() {
        return [BuildingLayer]::getStaticType_0()
        return $null
    }
    static [object] getStaticType_0() {
        return 2
        return $null
    }
    [object] getRotationAnimationInterface_0() {
        return ([AdvancedRTSGameLayer]$this).getRotationAnimationInterface_0()
        return $null
    }
    [void] setFrame_1($index) {
        ([AdvancedRTSGameLayer]$this).setFrame_1($index)
    }
}


