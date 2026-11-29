# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayer : MultiPlayerGameLayer {
    static [string] $jinterfaces = ' TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface '
    [object] $debug = $false
    [object] $showMoreCaptionStates = $false
    [object] $inputProcessorArray = $null
    [object] $rtsLayer2LogHelper = $null
    [object] $waypointLogHelperP = $null
    [object] $waypoint2LogHelperP = $null
    [object] $waypointRunnableLogHelperP = $null
    [object] $rtsFormInput = $null
    [object] $verticleBuildAnimationInterface = $null
    [object] $rangeAnimation = $null
    [object] $initRangeAnimation = $null
    [object] $sensorRangeAnimation = $null
    [object] $initSensorRangeAnimation = $null
    [object] $baseAnimationInterface = $null
    [object] $buildFrameTimeHelper = $null
    [object] $buildAnimationInterface = $null
    [object] $animationInterface = $null
    [object] $initAnimationInterface = $null
    [object] $indexedButShouldBeRotationAnimationInterface = $null
    [object] $emptyAnimationInterface = $null
    [object] $destroyAnimationInterface = $null
    [object] $fireTimeHelper = $null
    [object] $rootName = $null
    [object] $hashtable = $null
    [object] $BUILD_VALUE = 0
    [object] $geographicMapCellPositionAreaBase = $null
    [object] $healthInterface = $null
    [object] $level = 0
    [object] $maxLevel = 0
    [object] $hackVerticleBuild = 0
    [object] $slightAngle = 0
    [object] $percentCompleteP = 0
    [object] $destroyed = $false
    [object] $selected = $false
    [object] $rtsLayerUtil = $null
    [object] $layerDistanceUtil = $null
    static [object] $id = 0
    static [object] $MAIN_INDEX = 0
    static [object] $SECONDARY_INDEX = 1

    [void] initFields_RTSLayer() {
        $this.debug = $true
        $this.showMoreCaptionStates = $this.debug
        $this.inputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.rtsLayer2LogHelper = [RTSLayer2LogHelper]::getInstance_0()
        $this.waypointLogHelperP = [WaypointLogHelper]::getInstance_0()
        $this.waypoint2LogHelperP = [Waypoint2LogHelper]::getInstance_0()
        $this.waypointRunnableLogHelperP = [WaypointRunnableLogHelper]::getInstance_0()
        $this.buildFrameTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(50)
        $this.fireTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(700)
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $this.BUILD_VALUE = 63
        $this.healthInterface = [Health]::NULL_HEALTH
        $this.level = 1
        $this.maxLevel = 1
        $this.hackVerticleBuild = $this.BUILD_VALUE
        $this.slightAngle = 0
        $this.destroyed = $false
        $this.selected = $false
        $this.rtsLayerUtil = [RTSLayerUtil]::getInstance_0()
        $this.layerDistanceUtil = [LayerDistanceUtil]::getInstance_0()
    }
    static [object] createSimulatedInstance_1($remoteInfo_l) {
        $nullAnimationInterfaceFactoryInterface = [NullAnimationFactory]::getFactoryInstance_0()
        $nullIndexedAnimationInterfaceFactoryInterface = [NullIndexedAnimationFactory]::getFactoryInstance_0()
        return [RTSLayer]::new().jinit_RTSLayer_16([RemoteInfo]::REMOTE_INFO, [GroupFactory]::getInstance_0().NULL_GROUP_ARRAY, [StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING, [Health]::NULL_HEALTH, [NullRTSFormInputFactory]::getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, [NullIndexedAnimationFactory]::getFactoryInstance_0(), [RectangleFactory]::SINGLETON, 0, 0, [TileLayerPositionIntoViewPosition]::new().jinit_TileLayerPositionIntoViewPosition_0())
        return $null
    }
    [object] jinit_RTSLayer_16($remoteInfo_l, $groupInterface_l, $rootName_l, $name, $healthInterface_l, $rtsFormInput_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition) {
        $this.jinit_MultiPlayerGameLayer_5($remoteInfo_l, $groupInterface_l, $name, $rectangle, $viewPosition)
        $this.initFields_RTSLayer()
        $this.initInputProcessors_0()
        $this.rootName = $rootName_l
        $this.healthInterface = $healthInterface_l
        $this.rtsFormInput = $rtsFormInput_l
        $this.setPosition_3($x, $y, $this.z)
        $this.verticleBuildAnimationInterface = $verticleBuildAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.buildAnimationInterface = $buildAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.baseAnimationInterface = $baseAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.emptyAnimationInterface = $emptyAnimationInterfaceFactoryInterface.getInstance_1(0)
        $this.indexedButShouldBeRotationAnimationInterface = $animationInterfaceFactoryInterface.getInstance_1(0)
        $this.initAnimationInterface = $this.indexedButShouldBeRotationAnimationInterface
        $this.destroyAnimationInterface = $proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation_1($this.indexedButShouldBeRotationAnimationInterface)
        $animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.rangeAnimation = $animation
        $this.initRangeAnimation = $animation
        $this.sensorRangeAnimation = $animation
        $this.initSensorRangeAnimation = $animation
        $this.animationInterface = $this.initAnimationInterface
        $this.geographicMapCellPositionAreaBase = [GeographicMapCellPositionArea]::new().jinit_GeographicMapCellPositionArea_1($this)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([MultiPlayerGameLayer]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $viewPosition2 = $this.getViewPosition_0()
        $viewPosition2.setTiledLayer_1($tiledLayer)
        $this.updateWaypointBehavior_1($geographicMapInterface)
    }
    [void] updateWaypointBehavior_1($geographicMapInterface) {
        $this.geographicMapCellPositionAreaBase.update_1($geographicMapInterface)
    }
    [void] construct_1($rtsPlayerLayerInterface) {
        [ViewPositionEventHandler]::getInstance_0().addListener_1($this)
        $this.animationInterface = $this.buildAnimationInterface
        $this.hackVerticleBuild = 0
    }
    [void] select_0() {
        $this.rangeAnimation = $this.initRangeAnimation
        $this.sensorRangeAnimation = $this.initSensorRangeAnimation
        $this.setSelected_1($true)
    }
    [void] deselect_0() {
        $animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.rangeAnimation = $animation
        $this.sensorRangeAnimation = $animation
        $this.setSelected_1($false)
    }
    [void] setSelected_1($selected_l) {
        $this.selected = $selected_l
    }
    [object] isSelected_0() {
        return $this.selected
        return $null
    }
    [object] getPercentComplete_0() {
        return $this.percentCompleteP
        return $null
    }
    [object] getScrollSelectionForm_0() {
        return [ScrollSelectionForm]::getNullScrollSelectionForm_0()
        return $null
    }
    [void] initInputProcessors_0() {
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
    }
    [void] processBuiltTick_1($allBinaryLayerManager) {
        $this.animationInterface = $this.indexedButShouldBeRotationAnimationInterface
    }
    [void] processTick_1($allBinaryLayerManager) {
        try {
            if ($this.isCompleted_0()) {
                $this.processBuiltTick_1($allBinaryLayerManager)
            } else {
                $this.build_0()
            }
        } catch {
            $jcaughtN89335 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89335, [Exception])) {
                $e = $jcaughtN89335
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processTick', $e)
            } else {
                throw $jcaughtN89335
            }
        }
    }
    [void] processInput_1($layerManager) {
    }
    [void] reload_0() {
    }
    [void] onMovement_1($trackingEvent) {
    }
    [void] onMovementFound_1($trackingEvent) {
    }
    [void] paint_1($graphics) {
        ([MultiPlayerGameLayer]$this).paintFirst_1($graphics)
        $viewPosition = $this.getViewPosition_0()
        $viewX = $viewPosition.getX_0()
        $viewY = $viewPosition.getY_0()
        $this.getAnimationInterface_0().paintXY_3($graphics, $viewX, $viewY)
    }
    [void] damage_2($damage, $damageType) {
    }
    [object] getSourceId_0() {
        return [RTSLayer]::id
        return $null
    }
    [void] downgrade_0() {
        $this.rtsLayerUtil.downgrade_1($this)
    }
    [void] upgrade_0() {
        $this.rtsLayerUtil.upgrade_1($this)
    }
    [object] isCompleted_0() {
        if (($this.hackVerticleBuild -lt $this.BUILD_VALUE)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] build_0() {
        if ($this.buildFrameTimeHelper.isTimeTNT_0()) {
            $this.animationInterface = $this.buildAnimationInterface
            $this.verticleBuildAnimationInterface.nextFrame_0()
            $this.hackVerticleBuild++
        }
        $this.percentCompleteP = [JR]::idiv([JR]::imul(100, $this.hackVerticleBuild), $this.BUILD_VALUE)
        $this.getHudPaintable_0().updateInfo_0()
    }
    [object] isSelfUpgradeable_0() {
        return $true
        return $null
    }
    [object] getCost_0() {
        return $this.rtsLayerUtil.getCost_1($this)
        return $null
    }
    [object] getDowngradeCost_0() {
        return $this.rtsLayerUtil.getDowngradeCost_1($this)
        return $null
    }
    [object] getUpgradeCost_0() {
        return $this.rtsLayerUtil.getUpgradeCost_1($this)
        return $null
    }
    [object] isUpgradeable_0() {
        if (($this.getLevel_0() -lt $this.getMaxLevel_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isDowngradeable_0() {
        if (($this.getLevel_0() -gt 1)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getLevel_0() {
        return $this.level
        return $null
    }
    [void] setLevel_1($level_l) {
        $this.level = $level_l
    }
    [object] getVerticleBuildAnimationInterface_0() {
        return $this.verticleBuildAnimationInterface
        return $null
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [void] setAnimationInterface_1($animationInterface_l) {
        $this.animationInterface = $animationInterface_l
    }
    [void] setTarget_1($targetGameLayer) {
        $anotherTargetDistance = $this.layerDistanceUtil.getDistance_2($this, $targetGameLayer)
        $waypointBehaviorBase = $this.getWaypointBehavior_0()
        $waypointBehaviorBase.setTargetWithDistance_2($targetGameLayer, $anotherTargetDistance)
    }
    [object] createHudPaintable_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getHudPaintable_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getMaxLevel_0() {
        return $this.maxLevel
        return $null
    }
    [void] setMaxLevel_1($maxLevel_l) {
        $this.maxLevel = $maxLevel_l
    }
    [object] getHealthInterface_0() {
        return $this.healthInterface
        return $null
    }
    [void] setHealthInterface_1($healthInterface_l) {
        $this.healthInterface = $healthInterface_l
    }
    [object] getRTSFormInput_0() {
        return $this.rtsFormInput
        return $null
    }
    [object] isDestroyed_0() {
        return $this.destroyed
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        $this.destroyed = $destroyed_l
        if ($this.isDestroyed_0()) {
            [DestroyedLayerProcessor]::getInstance_0().add_1($this)
            [ViewPositionEventHandler]::getInstance_0().removeListener_1($this)
        }
    }
    [object] getEndGeographicMapCellPositionList_0() {
        return $this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        return $null
    }
    [object] getGeographicMapCellPositionArea_0() {
        return $this.geographicMapCellPositionAreaBase
        return $null
    }
    [object] shouldHandleStartSameAsEnd_0() {
        return $true
        return $null
    }
    [void] handleCost_1($ownerLayer) {
    }
    [object] getWaypointBehavior_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getParentLayer_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getRTSLayer2LogHelper_0() {
        return $this.rtsLayer2LogHelper
        return $null
    }
    [object] getWaypointLogHelper_0() {
        return $this.waypointLogHelperP
        return $null
    }
    [object] getWaypoint2LogHelper_0() {
        return $this.waypoint2LogHelperP
        return $null
    }
    [object] getWaypointRunnableLogHelper_0() {
        return $this.waypointRunnableLogHelperP
        return $null
    }
    [object] shouldAddWaypointFromBuilding_0() {
        return $false
        return $null
    }
    [object] getCaptionAnimationHelper_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isShowMoreCaptionStates_0() {
        return $this.showMoreCaptionStates
        return $null
    }
    [void] init_2($geographicMapCellHistory, $geographicMapCellPositionBasicArrayList) {
    }
    [object] getCurrentGeographicMapCellPosition_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getTopLeftGeographicMapCellPosition_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getMoveOutOfBuildAreaPath_1($geographicMapCellPosition) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setClosestGeographicMapCellHistory_1($pathsList) {
    }
    [void] teleportTo_1($geographicMapCellPosition) {
    }
    [void] setLoad_1($resource) {
    }
    [object] getSurroundingGeographicMapCellPositionList_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] trackTo_1($reason) {
    }
    [void] trackToDXY_2($dx, $dy) {
    }
    [object] isWaypointListEmptyOrOnlyTargets_0() {
        return $false
        return $null
    }
    [object] getTrackingEvent_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] buildingChase_2($allbinaryLayer, $cellPosition) {
        return $false
        return $null
    }
    [void] allStop_0() {
    }
    static [object] getMinStaticType_0() {
        return 1
        return $null
    }
    static [object] getMaxStaticType_0() {
        return 4
        return $null
    }
    static [object] isRTSLayer_1($layerInterface) {
        if ((($layerInterface.getType_0() -ge [RTSLayer]::getMinStaticType_0()) -and ($layerInterface.getType_0() -le [RTSLayer]::getMaxStaticType_0()))) {
            return $true
        }
        return $false
        return $null
    }
    [object] implmentsTickableInterface_0() {
        return $true
        return $null
    }
    [object] implmentsGameInputInterface_0() {
        return $true
        return $null
    }
    [object] getRootName_0() {
        return $this.rootName
        return $null
    }
    [object] getRotationAnimationInterface_0() {
        return $this.indexedButShouldBeRotationAnimationInterface
        return $null
    }
    [void] setFrame_1($index) {
        $this.getRotationAnimationInterface_0().setFrame_1($index)
    }
    [void] setRotationAnimationInterface_1($rotationAnimationInterface) {
        $this.indexedButShouldBeRotationAnimationInterface = $rotationAnimationInterface
    }
}


