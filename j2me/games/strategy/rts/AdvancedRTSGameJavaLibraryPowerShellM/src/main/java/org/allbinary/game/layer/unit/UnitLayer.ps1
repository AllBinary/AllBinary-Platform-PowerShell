# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class UnitLayer : AdvancedRTSGameLayer {
    static [string] $jinterfaces = ' BuildingEventListenerInterface TrackingEventListenerInterface '
    [object] $basicColorFactory = $null
    [object] $groupCommonFactory = $null
    [object] $layerPartialCellPositionsUtil = $null
    [object] $layerDistanceUtil = $null
    [object] $angleFactory = $null
    [object] $cellPositionFactory = $null
    [object] $maxResourceLoad = 0
    [object] $vehicleProperties = $null
    [object] $accelerationBasicDecimal = $null
    [object] $decelerationBasicDecimal = $null
    [object] $trackingEvent = $null
    [object] $damageFloaters = $null
    [object] $damageFloatersPaintableInterface = $null
    [object] $healthBar = $null
    [object] $moveSoundInterface = $null
    [object] $initResourceAnimation = $null
    [object] $resourceAnimation = $null
    [object] $initPathAnimation = $null
    [object] $pathAnimation = $null
    [object] $captionAnimationHelper = $null
    [object] $decalAnimation = $null
    [object] $waypointLayerInterfaceFactoryInterface = $null
    [object] $resourceLoad = 0
    [object] $weaponRange = 0
    [object] $rtsLogHelper = $null
    [object] $rotationAnimationInterfaceP = $null
    [object] $movementAngle = $null
    [object] $steeringInsideGeographicMapCellPosition = $null
    [object] $sensorGeographicMapCellPositionList = $null
    [object] $CAPITAL_EVENT = $null
    static [object] $partialPositionList = $null
    static [object] $SENSOR_RANGE_MULTIPLIER = 6
    static [object] $MOVE = 'Moving'

    static UnitLayer() {
        [UnitLayer]::partialPositionList = [BasicArrayListS]::new().jinit_BasicArrayListS_1(4)
    }

    [void] initFields_UnitLayer() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $this.layerPartialCellPositionsUtil = [LayerPartialCellPositionsUtil]::getInstance_0()
        $this.layerDistanceUtil = [LayerDistanceUtil]::getInstance_0()
        $this.angleFactory = [AngleFactory]::getInstance_0()
        $this.cellPositionFactory = [CellPositionFactory]::getInstance_0()
        $this.accelerationBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1(1600)
        $this.decelerationBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1([JR]::i32(-1000))
        $this.resourceAnimation = [NullIndexedAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.pathAnimation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.captionAnimationHelper = [CaptionAnimationHelper]::new().jinit_CaptionAnimationHelper_5([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([LayerCaptionResources]::getInstance_0().RESOURCE).getInstance_1(0), [JR]::i32(-23), [JR]::i32(-25), 6, 0)
        $this.resourceLoad = 0
        $this.rtsLogHelper = [RTSLayerLogHelper]::getInstance_0()
        $this.movementAngle = $this.angleFactory.NOT_ANGLE
        $this.steeringInsideGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.sensorGeographicMapCellPositionList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.CAPITAL_EVENT = [CapitalEvent]::new().jinit_CapitalEvent_1($this)
    }
    [object] jinit_UnitLayer_25($remoteInfo_l, $parentLayer_l, $advancedRTSProperties, $groupInterface_l, $rootName_l, $name, $vehicleProperties_l, $healthInterface_l, $maxResourceLoad_l, $moveSoundInterface_l, $waypointLayerInterfaceFactoryInterface_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $decalAnimationInterfaceFactoryInterface, $resourceAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $direction, $x, $y, $z, $viewPosition) {
        $this.jinit_AdvancedRTSGameLayer_18($remoteInfo_l, $parentLayer_l, $advancedRTSProperties, $groupInterface_l, $rootName_l, $name, $healthInterface_l, [WaypointRTSFormInput]::new().jinit_WaypointRTSFormInput_2($groupInterface_l, $true), $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition)
        $this.initFields_UnitLayer()
        $this.setCollidableInferface_1([CollidableUnitBehavior]::new().jinit_CollidableUnitBehavior_1($true))
        $this.waypointLayerInterfaceFactoryInterface = $waypointLayerInterfaceFactoryInterface_l
        $this.maxResourceLoad = $maxResourceLoad_l.shortValue_0()
        $this.moveSoundInterface = $moveSoundInterface_l
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().DAMAGE_FLOATERS)) {
            $this.damageFloaters = [PtsDamageFloaters]::new().jinit_PtsDamageFloaters_1($this)
            $this.damageFloatersPaintableInterface = $this.damageFloaters
        } else {
            $this.damageFloatersPaintableInterface = [NullPaintable]::getInstance_0()
            $this.damageFloaters = [DamageFloaters]::new().jinit_DamageFloaters_0()
        }
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().HEALTH_BARS)) {
            $this.healthBar = [HealthBar]::new().jinit_HealthBar_4($this, $this.getHealthInterface_0(), [HealthBarTwodAnimation]::new().jinit_HealthBarTwodAnimation_2($this, [BasicHudFactory]::getInstance_0().BOTTOMLEFT), [JR]::i32(-1))
        } else {
            $this.healthBar = [NullPaintable]::getInstance_0()
        }
        $this.decalAnimation = $decalAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.initResourceAnimation = $resourceAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.initResourceAnimation.setFrameByDirection_1($direction)
        $this.decalAnimation.setFrameByDirection_1($direction)
        $this.rotationAnimationInterfaceP = $this.indexedButShouldBeRotationAnimationInterface
        $this.rotationAnimationInterfaceP.setFrameByDirection_1($direction)
        $this.setMaxLevel_1(12)
        $this.vehicleProperties = $vehicleProperties_l
        $this.trackingEvent = [TrackingEvent]::new().jinit_TrackingEvent_1($this)
        $this.initPathAnimation = [PathAnimation]::new().jinit_PathAnimation_2($this, [LinePathRelativeAnimation]::getInstance_0())
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([AdvancedRTSGameLayer]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $this.initPathAnimation.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
    }
    [void] updateWaypointBehavior_1($geographicMapInterface) {
        $hashtable_l = [StdUtil]::getInstance_0().createHashtable_0()
        $hashtable_l.put_2($this.groupCommonFactory.ID, $this.getGroupInterface_0())
        $hashtable_l.put_2([Layer]::ID, $this)
        $hashtable_l.put_2([AllBinaryGameLayerManager]::ID, $this.allBinaryGameLayerManagerP)
        $this.setWaypointBehavior_1([UnitWaypointBehavior2]::new().jinit_UnitWaypointBehavior2_2($this, $this.waypointLayerInterfaceFactoryInterface.getNextInstance_4($hashtable_l, $this.x, $this.y, $this.z)))
        $features = [Features]::getInstance_0()
        $waypoint = $(if ([J2MEUtil]::isHTML_0()) { ,([MultipassNoCacheWaypoint]::new().jinit_MultipassNoCacheWaypoint_2($this, [AttackSound]::getInstance_0())) } else { ,([NoCacheWaypoint]::new().jinit_NoCacheWaypoint_2($this, [AttackSound]::getInstance_0())) })
        $this.getWaypointBehavior_0().setWaypoint_1($waypoint)
        ([AdvancedRTSGameLayer]$this).updateWaypointBehavior_1($geographicMapInterface)
        $this.initRangeHack_0()
    }
    [void] construct_1($rtsPlayerLayerInterface) {
        ([AdvancedRTSGameLayer]$this).construct_1($rtsPlayerLayerInterface)
        [TrackingEventHandler]::getInstance_0().addListenerInterface_1($this)
        [WaypointEventHandlerFactory]::getInstance_1($this.getGroupInterface_0()[0]).addListenerInterface_1($this.getUnitWaypointBehavior_0())
        [BuildingEventHandler]::getInstance_0().addListenerInterface_1($this)
        $this.getUnitWaypointBehavior_0().setCurrentPathGeographicMapCellPosition_1($this.getCurrentGeographicMapCellPosition_0())
        $this.updateSensorGeographicMapCellPositionList_0()
        $this.getUnitWaypointBehavior_0().setLastPathGeographicMapCellPosition_1($this.getUnitWaypointBehavior_0().getCurrentPathGeographicMapCellPosition_0())
    }
    [void] updateSensorGeographicMapCellPositionList_0() {
        if ([VisibleCellPositionsSingleton]::getInstance_0().shouldProcess_0()) {
            $currentGeographicMapCellPosition = $this.getCurrentGeographicMapCellPosition_0()
            $this.sensorGeographicMapCellPositionList.clear_0()
            $this.sensorGeographicMapCellPositionList.add_1($currentGeographicMapCellPosition)
            $sensorRange = [JR]::imul($this.weaponRange, [UnitLayer]::SENSOR_RANGE_MULTIPLIER)
            $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
            $totalCells = [JR]::idiv(([JR]::idiv($sensorRange, $tiledLayer.getCellHeight_0())), 2)
            $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
            $column = $currentGeographicMapCellPosition.getColumn_0()
            $row = $currentGeographicMapCellPosition.getRow_0()
            $lastColumn = [JR]::i32($column + $totalCells)
            $lastRow = [JR]::i32($row + $totalCells)
            if (($lastColumn -gt $tiledLayer.getColumns_0())) {
                $lastColumn = $tiledLayer.getColumns_0()
            }
            if (($lastRow -gt $tiledLayer.getRows_0())) {
                $lastRow = $tiledLayer.getRows_0()
            }
            $firstColumn = [JR]::i32($column - $totalCells)
            $firstRow = [JR]::i32($row - $totalCells)
            if (($firstColumn -lt 0)) {
                $firstColumn = 0
            }
            if (($firstRow -lt 0)) {
                $firstRow = 0
            }
            $index = [JR]::i32($lastColumn - 1)
            for (; ($index -ge $firstColumn); $index--) {
                $index2 = [JR]::i32($lastRow - 1)
                for (; ($index2 -ge $firstRow); $index2--) {
                    $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($index, $index2)
                    if ((-not $this.sensorGeographicMapCellPositionList.contains_1($geographicMapCellPosition))) {
                        $this.sensorGeographicMapCellPositionList.add_1($geographicMapCellPosition)
                    }
                }
            }
        }
    }
    [object] getSensorGeographicMapCellPositionList_0() {
        return $this.sensorGeographicMapCellPositionList
        return $null
    }
    [void] select_0() {
        $this.pathAnimation = $this.initPathAnimation
        ([AdvancedRTSGameLayer]$this).select_0()
    }
    [void] deselect_0() {
        $this.pathAnimation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        ([AdvancedRTSGameLayer]$this).deselect_0()
    }
    [void] setSelected_1($selected_l) {
        ([AdvancedRTSGameLayer]$this).setSelected_1($selected_l)
        if ($selected_l) {
            if ($this.debug) {
                $this.rtsLogHelper = [RTSLayerSelectedLogHelper]::getInstance_0()
            }
            $this.rtsLayer2LogHelper = [RTSLayer2SelectedLogHelper]::getInstance_0()
        } else {
            if ($this.debug) {
                $this.rtsLogHelper = [RTSLayerLogHelper]::getInstance_0()
            }
            $this.rtsLayer2LogHelper = [RTSLayer2LogHelper]::getInstance_0()
        }
    }
    [void] setClosestGeographicMapCellHistory_1($pathsList) {
        $this.rtsLogHelper.setClosestGeographicMapCellHistory_2($this, $pathsList)
        $closestIndex = [JR]::i32(-1)
        $shortestDistance = [JInteger]::MAX_VALUE
        $currentDistance = [JInteger]::MAX_VALUE
        $index = [JR]::i32($pathsList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $geographicMapCellPositionBasicArrayList = $pathsList.get_1($index)
            $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList.get_1([JR]::i32($geographicMapCellPositionBasicArrayList.size_0() - 1))
            $currentDistance = $this.layerDistanceUtil.getDistanceAt_2($this, $geographicMapCellPosition.getMidPoint_0())
            if (($currentDistance -lt $shortestDistance)) {
                $shortestDistance = $currentDistance
                $closestIndex = $index
            }
        }
        if (($closestIndex -ge 0)) {
            $geographicMapCellPositionBasicArrayList = $pathsList.get_1($closestIndex)
            $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList.get_1(0)
            $this.teleportTo_1($geographicMapCellPosition)
        }
    }
    [void] init_2($geographicMapCellHistory, $geographicMapCellPositionBasicArrayList) {
        $geographicMapCellHistory.trackAll_1($geographicMapCellPositionBasicArrayList)
    }
    [void] onMovement_1($trackingEvent_l) {
        try {
            $layerInterface = $trackingEvent_l.getLayerInterface_0()
            if ((-not [JR]::eq($layerInterface.getGroupInterface_0()[0], $this.getGroupInterface_0()[0]))) {
                $this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1($layerInterface)
                $layerInterface.onMovementFound_1($this.getTrackingEvent_0())
            }
        } catch {
            $jcaughtN107116 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN107116, [Exception])) {
                $e = $jcaughtN107116
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onMovement', $e)
            } else {
                throw $jcaughtN107116
            }
        }
    }
    [void] onMovementFound_1($trackingEvent_l) {
        $layerInterface = $trackingEvent_l.getLayerInterface_0()
        if ((-not [JR]::eq($layerInterface.getGroupInterface_0()[0], $this.getGroupInterface_0()[0]))) {
            $this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1($layerInterface)
        }
    }
    [void] initRangeHack_0() {
        $basicWeaponPart = $this.getPartInterfaceArray_0()[0]
        $weaponProperties = $basicWeaponPart.getWeaponProperties_0()
        $this.weaponRange = $weaponProperties.getRange_0()
        $this.initRangeAnimation = [AdjustedCircleAnimation]::createW_4($this.weaponRange, $this.weaponRange, $this.getWidth_0(), $this.basicColorFactory.GREEN)
        $sensorRange = [JR]::imul($this.weaponRange, [UnitLayer]::SENSOR_RANGE_MULTIPLIER)
        $this.initSensorRangeAnimation = [AdjustedCircleAnimation]::createW_4($sensorRange, $sensorRange, $this.getWidth_0(), $this.basicColorFactory.RED)
        $this.getUnitWaypointBehavior_0().initRange_1($this.weaponRange)
        $this.fireTimeHelper.delay = ([JR]::i32($weaponProperties.getReloadTime_0()))
    }
    [void] processBuiltTick_1($allBinaryLayerManager) {
        if ((-not $this.getHealthInterface_0().isAlive_0())) {
            if ($this.isReadyForExplosion_0()) {
                $currentFrame = $this.destroyAnimationInterface.getFrame_0()
                $size = ($this.destroyAnimationInterface.getSize_0() - 1)
                if (($currentFrame -eq $size)) {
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
                $this.setReadyForExplosion_1($true)
            }
        } else {
            ([AdvancedRTSGameLayer]$this).processBuiltTick_1($allBinaryLayerManager)
        }
        $this.captionAnimationHelper.tick_0()
        $this.getUnitWaypointBehavior_0().processTick_1($allBinaryLayerManager)
    }
    [void] teleportTo_1($geographicMapCellPosition) {
        $point = $geographicMapCellPosition.getMidPoint_0()
        $this.setPosition_3([JR]::i32($point.getX_0() - $this.getHalfWidth_0()), [JR]::i32($point.getY_0() - $this.getHalfHeight_0()), $this.z)
    }
    [object] getCurrentGeographicMapCellPosition_0() {
        $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2(($this.x + $this.getHalfWidth_0()), ($this.y + $this.getHalfHeight_0()))
        $raceTrackGeographicMap = $geographicMapInterface
        if ((-not $raceTrackGeographicMap.isValid_1($geographicMapCellPosition))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Position is not really on the map: ' + [JR]::str($geographicMapCellPosition))))
        }
        return $geographicMapCellPosition
        return $null
    }
    [void] fire_2($layerManager, $gameKeyEvent) {
        if ($this.fireTimeHelper.isTimeTNT_0()) {
            $this.fireAll_1($layerManager)
        } else {
            $this.reload_0()
        }
    }
    [void] left_0() {
        $this.initResourceAnimation.previousRotation_0()
        $this.decalAnimation.previousRotation_0()
        $this.rotationAnimationInterfaceP.previousRotation_0()
    }
    [void] right_0() {
        $this.initResourceAnimation.nextRotation_0()
        $this.decalAnimation.nextRotation_0()
        $this.rotationAnimationInterfaceP.nextRotation_0()
    }
    [void] down_0() {
        $velocityProperties = $this.getVehicleProperties_0().getVelocityProperties_0()
        if ((-not $velocityProperties.isOverXYMaxForwardVelocity_0())) {
            $this.accelerate_1($this.decelerationBasicDecimal)
        }
    }
    [void] up_0() {
        $velocityProperties = $this.getVehicleProperties_0().getVelocityProperties_0()
        if ((-not $velocityProperties.isOverXYMaxForwardVelocity_0())) {
            $this.accelerate_1($this.accelerationBasicDecimal)
        }
    }
    [void] initInputProcessors_0() {
        $this.inputProcessorArray[[Canvas]::RIGHT] = [SpecialRightGameInputProcessor]::new().jinit_SpecialRightGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::LEFT] = [SpecialLeftGameInputProcessor]::new().jinit_SpecialLeftGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_NUM0] = [SpecialFireGameInputProcessor]::new().jinit_SpecialFireGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_POUND] = $this.inputProcessorArray[[Canvas]::KEY_NUM0]
        $this.inputProcessorArray[[Canvas]::DOWN] = [SpecialDownGameInputProcessor]::new().jinit_SpecialDownGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::UP] = [SpecialUpGameInputProcessor]::new().jinit_SpecialUpGameInputProcessor_1($this)
        ([AdvancedRTSGameLayer]$this).initInputProcessors_0()
    }
    [void] processInput_1($layerManager) {
        $list = $this.getGameKeyEventList_0()
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list.get_1($index)
            $key = [GameKeyEventUtil]::getKey_1($anyType)
            $this.inputProcessorArray[$key].processEvent_2($layerManager, [GameKeyEvent]::NONE)
        }
        $list.clear_0()
        $this.groundFriction_0()
        $this.move_0()
    }
    [void] accelerate_1($accelerate) {
        $this.getVehicleProperties_0().getVelocityProperties_0().addVelocityi_3($accelerate.getUnscaled_0(), $this.rotationAnimationInterfaceP.getAngleInfoP_0().getAngle_0(), 90)
    }
    [void] fireAll_1($layerManager) {
        $angleInfo = $this.rotationAnimationInterfaceP.getAngleInfoP_0()
        $angle = [JR]::d2i((($angleInfo.getAngle_0() + $this.slightAngle)))
        $this.hashtable.put_2([SmallIntegerSingletonFactory]::getInstance_0().getAt_1(1), [SmallIntegerSingletonFactory]::getInstance_0().getAt_1([JR]::d2i([AngleFactory]::getInstance_0().getAt_1($angle).getValue_0())))
        $salvoInterface = $this.getPartInterfaceArray_0()[0]
        $salvoInterface.process_3($layerManager, [JR]::i16($angle), [JR]::i16(90))
    }
    [void] downgrade_0() {
        if (($this.getLevel_0() -gt 1)) {
            ([AdvancedRTSGameLayer]$this).downgrade_0()
        }
    }
    [void] upgrade_0() {
        ([AdvancedRTSGameLayer]$this).upgrade_0()
        $this.initRangeHack_0()
    }
    [void] groundFriction_0() {
        $vehicleFrictionProperties = $this.getVehicleProperties_0().getVehicleFrictionProperties_0()
        $this.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2($this.getVehicleProperties_0().getVelocityProperties_0(), $vehicleFrictionProperties.getTireFrictionNominator_0())
    }
    [void] trackTo_1($reason) {
        $waypointBehaviorBase_l = $this.waypointBehaviorBase
        $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition_0()
        $point = $nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
        $dx = [JR]::i32(([JR]::i32($this.getXP_0() + $this.getHalfWidth_0())) - $point.getX_0())
        $dy = [JR]::i32(([JR]::i32($this.getYP_0() + $this.getHalfHeight_0())) - $point.getY_0())
        $this.rtsLogHelper.trackTo_5($this, $nextUnvisitedPathGeographicMapCellPosition, $dx, $dy, $reason)
        $this.trackToDXY_2($dx, $dy)
    }
    [void] trackToDXY_2($dx, $dy) {
        $angleOfTarget = 0
        $this.trackToDXYTargetAngle_3($dx, $dy, $angleOfTarget)
    }
    [object] turnTo_3($dx, $dy, $targetAngle) {
        $waypointBehaviorBase_l = $this.waypointBehaviorBase
        $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition_0()
        $evading = $false
        if (([JR]::eq($this.getUnitWaypointBehavior_0().getSensorAction_0(), [SensorActionFactory]::getInstance_0().EVADE))) {
            $this.rtsLogHelper.evade_1($this)
            $evading = $true
            $targetAngle = [JR]::i32($targetAngle + 180)
        }
        $angleInfo = $this.rotationAnimationInterfaceP.getAngleInfoP_0()
        $angle = [FrameUtil]::getInstance_0().adjustAngleToFrameAngle_1([JR]::i32($angleInfo.getAngle_0() - 270))
        $this.rtsLogHelper.turnTo_8($this, $dx, $dy, $angleInfo, $angle, $this.movementAngle, $evading, $targetAngle)
        $gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        if ((($dx -eq 0) -and ($dy -eq 0))) {
            $this.rtsLogHelper.doneMoving_1($this)
            return $true
        } elseif ((([JR]::d2i($this.movementAngle.getValue_0())) -eq $angle)) {
            if ((($dx -gt 0) -and ([JR]::eq($this.movementAngle, $this.angleFactory.LEFT)))) {
                $this.rtsLogHelper.movingLeft_1($this)
                return $false
            }
            if ((($dx -lt 0) -and ([JR]::eq($this.movementAngle, $this.angleFactory.RIGHT)))) {
                $this.rtsLogHelper.movingRight_1($this)
                return $false
            }
            if ((($dy -gt 0) -and ([JR]::eq($this.movementAngle, $this.angleFactory.UP)))) {
                $this.rtsLogHelper.movingUp_1($this)
                return $false
            }
            if ((($dy -lt 0) -and ([JR]::eq($this.movementAngle, $this.angleFactory.DOWN)))) {
                $this.rtsLogHelper.movingDown_1($this)
                return $false
            }
            $this.rtsLogHelper.currentMoveEnded_1($this)
            if ((([JR]::eq($this.movementAngle, $this.angleFactory.LEFT)) -or ([JR]::eq($this.movementAngle, $this.angleFactory.RIGHT)))) {
                $this.handleDeltalY_2($dx, $dy)
            } elseif ((([JR]::eq($this.movementAngle, $this.angleFactory.UP)) -or ([JR]::eq($this.movementAngle, $this.angleFactory.DOWN)))) {
                $this.handleDeltalX_2($dx, $dy)
            }
            return $true
        } else {
            if ((-not [JR]::eq($nextUnvisitedPathGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                if ((-not [JR]::eq($this.steeringInsideGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition))) {
                    if ((([JMath]::abs_1($dx) -gt [JMath]::abs_1($dy)) -and ($dy -ne 0))) {
                        $this.handleDeltalY_2($dx, $dy)
                    } elseif (($dx -ne 0)) {
                        $this.handleDeltalX_2($dx, $dy)
                    } else {
                        $this.handleDeltalY_2($dx, $dy)
                    }
                }
                $deltaAngle2 = ($this.movementAngle.getValue_0() - $angle)
                if (($deltaAngle2 -gt 0)) {
                    $this.rtsLogHelper.rotateRight_1($this)
                    $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::RIGHT))
                } else {
                    $this.rtsLogHelper.rotateLeft_1($this)
                    $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::LEFT))
                }
                return $true
            } else {
                $this.rtsLogHelper.noRotation_1($this)
            }
            return $false
        }
        return $null
    }
    [void] handleDeltalX_2($dx, $dy) {
        $waypointBehaviorBase_l = $this.waypointBehaviorBase
        $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition_0()
        if (($dx -gt 0)) {
            $this.movementAngle = $this.angleFactory.LEFT
            $this.steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition
        } else {
            $this.movementAngle = $this.angleFactory.RIGHT
            $this.steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition
        }
        $this.rtsLogHelper.handle_2($this, $this.movementAngle)
    }
    [void] handleDeltalY_2($dx, $dy) {
        $waypointBehaviorBase_l = $this.waypointBehaviorBase
        $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition_0()
        if (($dy -gt 0)) {
            $this.movementAngle = $this.angleFactory.UP
            $this.steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition
        } else {
            $this.movementAngle = $this.angleFactory.DOWN
            $this.steeringInsideGeographicMapCellPosition = $nextUnvisitedPathGeographicMapCellPosition
        }
        $this.rtsLogHelper.handle_2($this, $this.movementAngle)
    }
    [void] trackToDXYTargetAngle_3($dx, $dy, $targetAngle) {
        $list = $this.getUnitWaypointBehavior_0().getSteeringVisitorList_0()
        if (($list.size_0() -gt 0)) {
            $index = [JR]::i32($list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $steeringVisitor = $list.get_1($index)
                $anyType = $steeringVisitor.visit_1($this)
                if (([JR]::isNull($anyType))) {
                    $list.removeAt_1($index)
                }
            }
            $this.fireOrMove_0()
        } elseif ((-not $this.turnTo_3($dx, $dy, $targetAngle))) {
            $this.fireOrMove_0()
        }
    }
    [void] fireOrMove_0() {
        $gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        if ($this.getUnitWaypointBehavior_0().needToMove_0()) {
            $this.rtsLayer2LogHelper.steeringUp_1($this)
            if (($this.showMoreCaptionStates -and (-not $this.captionAnimationHelper.isShowing_0()))) {
                $this.captionAnimationHelper.update_2([UnitLayer]::MOVE, $this.basicColorFactory.GREEN)
            }
            $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::UP))
        } else {
            $this.captionAnimationHelper.update_2([CommonPhoneStrings]::getInstance_0().FIRE, $this.basicColorFactory.RED)
            $this.rtsLayer2LogHelper.steeringFireOrStop_1($this)
            $this.allStop_0()
            $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::KEY_NUM0))
            [TrackingEventHandler]::getInstance_0().fireEvent_1($this.getTrackingEvent_0())
        }
    }
    [void] move_0() {
        try {
            $velocityProperties = $this.getVehicleProperties_0().getVelocityProperties_0()
            $velocityXScaled = [long]($velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0())
            $velocityYScaled = [long]($velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0())
            $this.getUnitWaypointBehavior_0().move_0()
            if ((($velocityXScaled -ne 0L) -or ($velocityYScaled -ne 0L))) {
                $this.getUnitWaypointBehavior_0().setMoving_1($true)
                $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
                $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
                $this.layerPartialCellPositionsUtil.getAllDXY_5($geographicMapInterface, $this, [JR]::i32($velocityXScaled), [JR]::i32($velocityYScaled), [UnitLayer]::getPartialpositionlist_0())
                $cellPosition = [DropCellPositionHistory]::getInstance_0().getCellPositionWithDrop_1([UnitLayer]::getPartialpositionlist_0())
                if (([JR]::eq($cellPosition, $this.cellPositionFactory.NONE))) {
                    $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
                    $tiledLayerUtil = [TiledLayerUtil]::getInstance_0()
                    $x = ($this.x + [JR]::i32($velocityXScaled))
                    $y = ($this.y + [JR]::i32($velocityYScaled))
                    $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $this.getWidth_0())
                    $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $this.getHeight_0())
                    $this.setPosition_3($x, $y, $this.z)
                } else {
                    $allbinaryLayer = [DropCellPositionHistory]::getInstance_0().getLayerInterface_1($cellPosition)
                    $this.getUnitWaypointBehavior_0().setMovingFromStopped_1($false)
                    $this.getUnitWaypointBehavior_0().addBuildingChase_2($allbinaryLayer, $cellPosition)
                }
            }
            if ($this.getUnitWaypointBehavior_0().isMoving_0()) {
                [TrackingEventHandler]::getInstance_0().fireEvent_1($this.getTrackingEvent_0())
            } else {
                $this.getUnitWaypointBehavior_0().setMovingFromStopped_1($false)
            }
            if (($this.getUnitWaypointBehavior_0().isMovingFromStopped_0() -and $this.isVisible_0())) {
                [SecondaryPlayerQueueFactory]::getInstance_0().add_1($this.moveSoundInterface)
            }
        } catch {
            $jcaughtN116753 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN116753, [Exception])) {
                $e = $jcaughtN116753
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'move', $e)
            } else {
                throw $jcaughtN116753
            }
        }
    }
    [void] allStop_0() {
        $velocityProperties = $this.getVehicleProperties_0().getVelocityProperties_0()
        $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
        $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
    }
    [void] paint_1($graphics) {
        if ($this.isVisible_0()) {
            ([AdvancedRTSGameLayer]$this).paint_1($graphics)
            $viewPosition = $this.getViewPosition_0()
            $viewX = $viewPosition.getX_0()
            $viewY = $viewPosition.getY_0()
            $this.decalAnimation.paintXY_3($graphics, $viewX, $viewY)
            $this.rangeAnimation.paintXY_3($graphics, $viewX, $viewY)
            $this.sensorRangeAnimation.paintXY_3($graphics, $viewX, $viewY)
            $this.damageFloatersPaintableInterface.paint_1($graphics)
            $this.healthBar.paint_1($graphics)
            $this.captionAnimationHelper.paintXY_3($graphics, $viewX, $viewY)
            $this.pathAnimation.paintXY_3($graphics, $viewX, $viewY)
            $this.resourceAnimation.paintXY_3($graphics, $viewX, $viewY)
        }
    }
    [void] onBuildingEvent_1($event_) {
        $buildingLayer = $event_.getRtsLayer_0()
        $this.getUnitWaypointBehavior_0().moveAwayFromBuilding_1($buildingLayer)
    }
    [object] getVehicleProperties_0() {
        return $this.vehicleProperties
        return $null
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
    [void] setDestroyed_1($destroyed_l) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'setDestroyed')
        ([AdvancedRTSGameLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            [WaypointEventHandlerFactory]::getInstance_1($this.getGroupInterface_0()[0]).removeListener_1($this.getUnitWaypointBehavior_0())
            [TrackingEventHandler]::getInstance_0().removeListener_1($this)
            [BuildingEventHandler]::getInstance_0().removeListener_1($this)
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
    [object] getLoad_0() {
        return $this.resourceLoad
        return $null
    }
    [void] clearResourceAnimation_0() {
        $this.resourceAnimation = [NullIndexedAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
    }
    [void] setLoad_1($resource) {
        if (($resource -gt 0)) {
            $this.resourceAnimation = $this.initResourceAnimation
        } else {
            $this.clearResourceAnimation_0()
        }
        $this.resourceLoad = $resource
    }
    [void] addLoad_1($resource) {
        $this.resourceLoad = [JR]::i32($this.resourceLoad + $resource)
    }
    [void] handleCost_1($ownerLayer) {
        if (($this.getLoad_0() -gt 0)) {
            $this.CAPITAL_EVENT.setValue_1($this.getLoad_0())
            [CapitalEventHandlerFactory]::getInstance_1($ownerLayer.getGroupInterface_0()[0]).fireEvent_1($this.CAPITAL_EVENT)
            $this.setLoad_1(0)
        }
    }
    [object] createHudPaintable_0() {
        $rtsLayerHudPaintable = [RTSLayerHudPaintable]::getInstance_0()
        $rtsLayerHudPaintable.setBasicColorP_1($this.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        $rtsLayerHudPaintable.setRtsLayer_1($this)
        return $rtsLayerHudPaintable
        return $null
    }
    [object] getHudPaintable_0() {
        $rtsLayerHudPaintable = [RTSLayerHudPaintable]::getInstance_0()
        return $rtsLayerHudPaintable
        return $null
    }
    [object] getType_0() {
        return 1
        return $null
    }
    static [object] getStaticType_0() {
        return 1
        return $null
    }
    [object] getUnitWaypointBehavior_0() {
        return $this.getWaypointBehavior_0()
        return $null
    }
    [object] getTrackingEvent_0() {
        return $this.trackingEvent
        return $null
    }
    [object] getCaptionAnimationHelper_0() {
        return $this.captionAnimationHelper
        return $null
    }
    [object] isSelfUpgradeable_0() {
        return $false
        return $null
    }
    [object] getMaxResourceLoad_0() {
        return $this.maxResourceLoad
        return $null
    }
    static [object] getPartialpositionlist_0() {
        return [UnitLayer]::partialPositionList
        return $null
    }
}


