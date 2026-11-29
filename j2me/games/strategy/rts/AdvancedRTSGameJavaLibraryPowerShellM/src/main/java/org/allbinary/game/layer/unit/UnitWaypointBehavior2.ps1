# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class UnitWaypointBehavior2 : UnitWaypointBehavior {
    [object] $logUtil = $null
    [object] $unitWaypointStrings = $null
    [object] $basicColorFactory = $null
    [object] $layerDistanceUtil = $null
    [object] $pathFindingThreadPool = $null
    [object] $progressTimeDelayHelper = $null
    [object] $wanderPathsList = $null
    [object] $waypointPathRunnable = $null
    [object] $sensorRange = 0
    [object] $closeRange = 0
    [object] $nextUnvisitedPathGeographicMapCellPosition = $null
    [object] $afterNextUnvisitedPathGeographicMapCellPosition = $null
    [object] $waitingOnTargetPath = $false
    [object] $waitingOnWaypointPath = $false
    [object] $targetWithoutCachedPathLayerInterface = $null
    [object] $buildingSteeringVisitor = $null
    static [object] $runningWaypointPathList = $null
    static [object] $TARGET_DISTANCE = 'Target Distance'
    static [object] $TARGET_LAYER = 'Target Layer'

    static UnitWaypointBehavior2() {
        [UnitWaypointBehavior2]::runningWaypointPathList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_UnitWaypointBehavior2() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.unitWaypointStrings = [UnitWaypointStrings]::getInstance_0()
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.layerDistanceUtil = [LayerDistanceUtil]::getInstance_0()
        $this.pathFindingThreadPool = [PathFindingThreadPool]::getInstance_0()
        $this.sensorRange = 0
        $this.closeRange = 0
        $this.nextUnvisitedPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.afterNextUnvisitedPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.targetWithoutCachedPathLayerInterface = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        $this.buildingSteeringVisitor = [UnitWaypointBehavior2_BuildingSteeringVisitor]::new().jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0()
    }
    [object] jinit_UnitWaypointBehavior2_2($ownerAdvancedRTSGameLayer, $fakeWaypoint) {
        $this.jinit_UnitWaypointBehavior_2($ownerAdvancedRTSGameLayer, $fakeWaypoint)
        $this.initFields_UnitWaypointBehavior2()
        $this.progressTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(5000)
        $this.wanderPathsList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $features = [Features]::getInstance_0()
        $this.waypointPathRunnable = $(if ([J2MEUtil]::isHTML_0()) { ,([MultipassWaypointPathRunnable]::new().jinit_MultipassWaypointPathRunnable_0()) } else { ,([WaypointPathRunnable]::new().jinit_WaypointPathRunnable_0()) })
        return $this
    }
    [void] initRange_1($weaponRange) {
        ([UnitWaypointBehavior]$this).initRange_1($weaponRange)
        $this.closeRange = $weaponRange
        $this.sensorRange = [JR]::imul($weaponRange, 4)
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange_3($this.associatedAdvancedRTSGameLayer, $this.closeRange, $this.sensorRange)
    }
    [object] getNextUnvisitedPathGeographicMapCellPosition_0() {
        return $this.nextUnvisitedPathGeographicMapCellPosition
        return $null
    }
    [object] isRunning_0() {
        if ($this.waypointPathRunnable.isRunning_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] processTick_1($allBinaryLayerManager) {
        if ($this.waypointPathRunnable.isRunning_0()) {
            if ((-not [JR]::eq($this.waypointPathsListP, [UnitWaypointBehavior2]::runningWaypointPathList))) {
                $this.waypointPathRunnable.setRunning_1($false)
                if ($this.waitingOnTargetPath) {
                    $this.setTargetPath_0()
                } elseif ($this.waitingOnWaypointPath) {
                    $this.setWaypointPath_1($this.waypointPathRunnable.getTargetLayer_0())
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should not happen'))
                }
            } else {
                return
            }
        }
        $this.processTargetList_0()
        if ((-not $this.waypointPathRunnable.isRunning_0())) {
            $this.processWaypoint_0()
        } else {
            return
        }
        if ((-not $this.waypointPathRunnable.isRunning_0())) {
            $this.processTargeting_0()
        } else {
            return
        }
        if ((-not $this.waypointPathRunnable.isRunning_0())) {
            $this.teleportIfNoProgress_0()
        } else {
            return
        }
    }
    [void] onEnemyMovement_1($layerInterface) {
        $anotherTargetDistance = $this.layerDistanceUtil.getDistance_2($this.associatedAdvancedRTSGameLayer, $layerInterface)
        if (([JR]::eq($layerInterface, $this.currentTargetLayerInterfaceP))) {
            $this.setCurrentTargetDistance_1($anotherTargetDistance)
        } else {
            $this.processPossibleTarget_2($layerInterface, $anotherTargetDistance)
        }
    }
    [void] processPossibleTarget_2($layerInterface, $anotherTargetDistance) {
        $isShorterThanCurrentTargetDistance = ($this.getCurrentTargetDistance_0() -gt $anotherTargetDistance)
        $isCurrentTargetDestroyed = ((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0())) -and $this.currentTargetLayerInterfaceP.isDestroyed_0())
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget_6($this.associatedAdvancedRTSGameLayer, $this, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed)
        if ((($this.isWaypointListEmptyOrOnlyTargets_0() -and $this.isInSensorRange_2($layerInterface, $anotherTargetDistance)) -and (($isShorterThanCurrentTargetDistance -or $isCurrentTargetDestroyed)))) {
            $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget_4($this.associatedAdvancedRTSGameLayer, $this, $layerInterface, $anotherTargetDistance)
            $this.setTarget_2($layerInterface, $anotherTargetDistance)
        } elseif (($this.isCloseRange_2($layerInterface, $anotherTargetDistance) -and (($isShorterThanCurrentTargetDistance -or $isCurrentTargetDestroyed)))) {
            $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser_4($this.associatedAdvancedRTSGameLayer, $this, $layerInterface, $anotherTargetDistance)
            $this.setTarget_2($layerInterface, $anotherTargetDistance)
        }
    }
    [void] teleportIfNoProgress_0() {
        if (($this.isTrackingWaypoint_0() -or $this.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0())) {
            if (($this.progressTimeDelayHelper.isTimeTNT_0() -and (-not [JR]::eq($this.nextUnvisitedPathGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) {
                $this.associatedAdvancedRTSGameLayer.teleportTo_1($this.nextUnvisitedPathGeographicMapCellPosition)
            }
            if ($this.getCompleteTimeDelayHelper_0().isTimeTNT_0()) {
                $geographicMapCellPosition = $this.currentGeographicMapCellHistoryP.getTracked_0().get_1([JR]::i32($this.currentGeographicMapCellHistoryP.getSize_0() - 1))
                $this.associatedAdvancedRTSGameLayer.teleportTo_1($geographicMapCellPosition)
            }
        }
    }
    [void] setTarget_2($layerInterface, $anotherTargetDistance) {
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget_4($this.associatedAdvancedRTSGameLayer, $this, $layerInterface, $anotherTargetDistance)
        $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.TARGET, [BasicColorFactory]::getInstance_0().GREEN)
        $this.associatedAdvancedRTSGameLayer.setLoad_1(0)
        $this.setCurrentTargetDistance_1($anotherTargetDistance)
        $this.setCurrentTargetLayerInterface_1($layerInterface)
        $this.setTrackingWaypoint_1($false)
        $this.targetList.clear_0()
        if (((-not $this.isCloseRange_2($layerInterface, $anotherTargetDistance)) -and $this.canInsertWaypoint_2(0, $this.currentTargetLayerInterfaceP))) {
            $geographicMapCellPosition = $this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
            $pathFindingLayerInterface = ($this.currentTargetLayerInterfaceP)
            $waypoint_l = $pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0()
            $list = $waypoint_l.getPathsListFromCacheOnly_1($geographicMapCellPosition)
            $this.setWaypointPathsList_1($list)
            if (([JR]::isNull($this.waypointPathsListP))) {
                $this.targetWithoutCachedPathLayerInterface = $this.currentTargetLayerInterfaceP
            } elseif (($this.waypointPathsListP.size_0() -ne 0)) {
                $this.setTargetPath_0()
            }
        }
    }
    [void] setTargetPath_0() {
        if ((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            if ($this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath_1($this.associatedAdvancedRTSGameLayer)
                $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.KILL, $this.basicColorFactory.ORANGE)
                $this.clearTarget_0()
                return
            }
            if (([JR]::eq($this.currentTargetLayerInterfaceP, $this.waypointPathRunnable.getTargetLayer_0()))) {
                $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath_2($this.associatedAdvancedRTSGameLayer, $this)
                $this.insertWaypoint_2(0, $this.currentTargetLayerInterfaceP)
                $this.setRandomGeographicMapCellHistory_1($this.waypointPathsListP)
            }
        }
    }
    [void] setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList) {
        $this.setCurrentPathGeographicMapCellPosition_1([SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        $this.nextUnvisitedPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ([UnitWaypointBehavior]$this).setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList)
    }
    [void] processWaypoint_0() {
        $size = $this.targetList.size_0()
        if (($size -gt 0)) {
            $targetLayer = $this.targetList.get_1(0)
            $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint_4($this.associatedAdvancedRTSGameLayer, $this, $targetLayer, $size)
            if ($targetLayer.isDestroyed_0()) {
                $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, $this.basicColorFactory.YELLOW)
                $this.removeWaypoint_2($targetLayer, $this.unitWaypointStrings.WAYPOINT_DESTROYED)
            } else {
                $geographicMapCellPosition = $this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
                if ($this.isTrackingWaypoint_0()) {
                    $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked_2($this.associatedAdvancedRTSGameLayer, $this)
                    if ($this.visitIfAtMidPoint_1($geographicMapCellPosition)) {
                        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit_2($this.associatedAdvancedRTSGameLayer, $geographicMapCellPosition)
                    }
                    if (($this.currentGeographicMapCellHistoryP.isAllVisited2_0() -and (-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0())))) {
                        $oldWaypointLayer = $this.currentTargetLayerInterfaceP
                        $oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1($this.associatedAdvancedRTSGameLayer)
                        $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.ALL_VISITED_SHORT, $this.basicColorFactory.GREEN)
                        $this.removeWaypoint_2($this.currentTargetLayerInterfaceP, $this.unitWaypointStrings.ALL_VISITED)
                    }
                } elseif ((([JR]::isNull($this.currentTargetLayerInterfaceP)) -or $this.waypointOverridesAttacking)) {
                    $list = $targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1($geographicMapCellPosition)
                    $this.setWaypointPathsList_1($list)
                    if (([JR]::isNull($this.waypointPathsListP))) {
                        $this.waitingOnWaypointPath = $true
                        $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.THINKING, $this.basicColorFactory.GREEN)
                        $this.runWaypointPathTask_1($targetLayer)
                        return
                    }
                    $this.setWaypointPath_1($targetLayer)
                }
            }
        }
    }
    [void] wander_0() {
        if ($this.currentGeographicMapCellHistoryP.isAllVisited2_0()) {
            $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander_1($this.associatedAdvancedRTSGameLayer)
            $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.WANDERING, $this.basicColorFactory.RED)
            $this.wanderPathsList.clear_0()
            $this.wanderPathsList.add_1($this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0())
            $this.setRandomGeographicMapCellHistory_1($this.wanderPathsList)
        }
        $this.visitIfAtMidPoint_1($this.getCurrentPathGeographicMapCellPosition_0())
        $this.updateCurrentPathGeographicMapCellPosition_0()
        $this.associatedAdvancedRTSGameLayer.trackTo_1($this.unitWaypointStrings.NEXT_PATH_NODE)
    }
    [object] visitIfAtMidPoint_1($geographicMapCellPosition) {
        $unitLayer = $this.associatedAdvancedRTSGameLayer
        if (((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and ([JR]::eq($this.nextUnvisitedPathGeographicMapCellPosition, $geographicMapCellPosition)))) {
            $point = $geographicMapCellPosition.getMidPoint_0()
            $afterNextPoint = $this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
            $beyondMidPoint = $true
            if (($geographicMapCellPosition.getColumn_0() -eq $this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn_0())) {
            } elseif (($point.getX_0() -lt $afterNextPoint.getX_0())) {
                if (([JR]::i32($unitLayer.getXP_0() + $unitLayer.getHalfWidth_0()) -lt $point.getX_0())) {
                    $beyondMidPoint = $false
                }
            } else {
                if (([JR]::i32($unitLayer.getXP_0() + $unitLayer.getHalfWidth_0()) -gt $point.getX_0())) {
                    $beyondMidPoint = $false
                }
            }
            if (($geographicMapCellPosition.getRow_0() -eq $this.afterNextUnvisitedPathGeographicMapCellPosition.getRow_0())) {
            } elseif (($point.getY_0() -lt $afterNextPoint.getY_0())) {
                if (([JR]::i32($unitLayer.getYP_0() + $unitLayer.getHalfHeight_0()) -lt $point.getY_0())) {
                    $beyondMidPoint = $false
                }
            } else {
                if (([JR]::i32($unitLayer.getYP_0() + $unitLayer.getHalfHeight_0()) -gt $point.getY_0())) {
                    $beyondMidPoint = $false
                }
            }
            if ($beyondMidPoint) {
                return $this.currentGeographicMapCellHistoryP.visit_1($geographicMapCellPosition)
            }
        }
        return $false
        return $null
    }
    [void] processTargetList_0() {
        $this.targetWithoutCachedPathLayerInterface = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        $index = [JR]::i32($this.getPossibleTargetList_0().size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $layerInterface = $this.getPossibleTargetList_0().get_1($index)
            if ($layerInterface.isDestroyed_0()) {
                $this.getPossibleTargetList_0().remove_1($layerInterface)
            } else {
                $this.onEnemyMovement_1($layerInterface)
            }
        }
        if ((-not [JR]::eq($this.targetWithoutCachedPathLayerInterface, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.waitingOnTargetPath = $true
            $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.THINKING_ABOUT_TARGET, $this.basicColorFactory.GREEN)
            $this.runWaypointPathTask_1($this.currentTargetLayerInterfaceP)
        }
        $this.getPossibleTargetList_0().clear_0()
    }
    [void] processTargeting_0() {
        if (((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0())) -and (($this.isInSensorRange_2($this.currentTargetLayerInterfaceP, $this.getCurrentTargetDistance_0()) -or $this.isTrackingWaypoint_0())))) {
            if ($this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed_1($this.associatedAdvancedRTSGameLayer)
                $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.KILL, $this.basicColorFactory.ORANGE)
                $this.clearTarget_0()
                return
            }
            $dx = 0
            $dy = 0
            if ($this.isTrackingWaypoint_0()) {
                $this.updateCurrentPathGeographicMapCellPosition_0()
                $point = $this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
                $dx = [JR]::i32([JR]::i32($this.associatedAdvancedRTSGameLayer.getXP_0() + $this.associatedAdvancedRTSGameLayer.getHalfWidth_0()) - $point.getX_0())
                $dy = [JR]::i32([JR]::i32($this.associatedAdvancedRTSGameLayer.getYP_0() + $this.associatedAdvancedRTSGameLayer.getHalfHeight_0()) - $point.getY_0())
                $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting_3($this.associatedAdvancedRTSGameLayer, $dx, $dy)
            } else {
                $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint_3($this.associatedAdvancedRTSGameLayer, $dx, $dy)
                $dx = [JR]::i32(([JR]::i32($this.associatedAdvancedRTSGameLayer.getXP_0() + $this.associatedAdvancedRTSGameLayer.getHalfWidth_0())) - ([JR]::i32($this.currentTargetLayerInterfaceP.getXP_0() + $this.currentTargetLayerInterfaceP.getHalfWidth_0())))
                $dy = [JR]::i32(([JR]::i32($this.associatedAdvancedRTSGameLayer.getYP_0() + $this.associatedAdvancedRTSGameLayer.getHalfHeight_0())) - ([JR]::i32($this.currentTargetLayerInterfaceP.getYP_0() + $this.currentTargetLayerInterfaceP.getHalfHeight_0())))
            }
            $this.associatedAdvancedRTSGameLayer.trackToDXY_2($dx, $dy)
        } else {
            if ($this.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0()) {
                $this.wander_0()
            } else {
                if ($this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.STOP, $this.basicColorFactory.YELLOW)
                }
                $this.associatedAdvancedRTSGameLayer.allStop_0()
            }
        }
    }
    [void] updateCurrentPathGeographicMapCellPosition_0() {
        $this.setLastPathGeographicMapCellPosition_1($this.getCurrentPathGeographicMapCellPosition_0())
        $this.setCurrentPathGeographicMapCellPosition_1($this.nextUnvisitedPathGeographicMapCellPosition)
        $this.nextUnvisitedPathGeographicMapCellPosition = $this.currentGeographicMapCellHistoryP.getFirstUnvisited_0()
        $this.afterNextUnvisitedPathGeographicMapCellPosition = $this.currentGeographicMapCellHistoryP.getAfterIfNotLast_1($this.nextUnvisitedPathGeographicMapCellPosition)
        if ((-not [JR]::eq($this.getCurrentPathGeographicMapCellPosition_0(), $this.nextUnvisitedPathGeographicMapCellPosition))) {
            $this.progressTimeDelayHelper.setStartTimeTNT_0()
        }
    }
    [void] setWaypointPath_1($waypointLayer) {
        if (($this.waypointPathsListP.size_0() -ne 0)) {
            $this.setCurrentTargetLayerInterface_1($waypointLayer)
            $MAX = [JInteger]::MAX_VALUE
            $this.setCurrentTargetDistance_1($MAX)
            $this.setRandomGeographicMapCellHistory_1($this.waypointPathsListP)
        } else {
            $waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1($this.associatedAdvancedRTSGameLayer)
            $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.ALREADY_THERE_SHORT, $this.basicColorFactory.YELLOW)
            $this.removeWaypoint_2($waypointLayer, $this.unitWaypointStrings.ALREADY_THERE)
        }
    }
    [void] runWaypointPathTask_1($waypointLayer) {
        $this.setWaypointPathsList_1([UnitWaypointBehavior2]::runningWaypointPathList)
        if ($this.waypointPathRunnable.isRunning_0()) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should never be running here'))
        }
        $this.waypointPathRunnable.setRunning_1($true)
        $this.waypointPathRunnable.setUnitLayer_1($this.associatedAdvancedRTSGameLayer)
        $this.waypointPathRunnable.setTargetLayer_1($waypointLayer)
        $this.pathFindingThreadPool.runTask_1($this.waypointPathRunnable)
    }
    [void] removeWaypoint_2($waypointLayer, $reason) {
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint_4($this.associatedAdvancedRTSGameLayer, $this, $waypointLayer, $reason)
        $this.targetList.remove_1($waypointLayer)
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList_3($this.associatedAdvancedRTSGameLayer, $this, $this.targetList)
        if (([JR]::eq($this.currentTargetLayerInterfaceP, $waypointLayer))) {
            $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear_1($this.associatedAdvancedRTSGameLayer)
            $this.clearTarget_0()
        }
    }
    [void] clearTarget_0() {
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget_1($this.associatedAdvancedRTSGameLayer)
        $this.setCurrentTargetLayerInterface_1([CollidableDestroyableDamageableLayer]::getNullInstance_0())
        $this.setTrackingWaypoint_1($false)
        $MAX = [JInteger]::MAX_VALUE
        $this.setCurrentTargetDistance_1($MAX)
        [TrackingEventHandler]::getInstance_0().fireEvent_1($this.associatedAdvancedRTSGameLayer.getTrackingEvent_0())
    }
    [object] isWaypointListEmptyOrOnlyTargets_0() {
        $list = $this.targetList
        if (($list.size_0() -eq 0)) {
            return $true
        }
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $layerInterface = $list.get_1($index)
            if ($layerInterface.isWaypointListEmptyOrOnlyTargets_0()) {
                return $false
            }
        }
        return $true
        return $null
    }
    [object] isCloseRange_2($layerInterface, $targetDistance) {
        return ($targetDistance -lt [JR]::i32($this.closeRange + $layerInterface.getHalfHeight_0()))
        return $null
    }
    [object] isInSensorRange_2($layerInterface, $targetDistance) {
        return ($targetDistance -lt [JR]::i32($this.sensorRange + $layerInterface.getHalfHeight_0()))
        return $null
    }
    [object] getCurrentTargetingStateString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $stringBuffer.append_1([UnitWaypointBehavior2]::TARGET_LAYER)
            $stringBuffer.append_1($this.commonSeps.SPACE)
            $stringBuffer.append_1($this.currentTargetLayerInterfaceP.getName_0())
            $stringBuffer.append_1(' with ')
            $stringBuffer.append_1([UnitWaypointBehavior2]::TARGET_DISTANCE)
            $stringBuffer.append_1($this.commonSeps.SPACE)
            $stringBuffer.appendint_1($this.getCurrentTargetDistance_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [void] addWaypointFromUser_1($advancedRTSGameLayer) {
        if ($advancedRTSGameLayer.isDestroyed_0()) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Trying to add a dead: ' + [JR]::str($advancedRTSGameLayer))))
        }
        $this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser_2($this.associatedAdvancedRTSGameLayer, $advancedRTSGameLayer)
        $this.targetList.clear_0()
        $this.targetList.add_1($advancedRTSGameLayer)
        $this.clearTarget_0()
    }
    [void] addBuildingChase_2($allbinaryLayer, $cellPosition) {
        if ((-not $this.buildingSteeringVisitor.getList_0().contains_1($allbinaryLayer))) {
            $this.buildingSteeringVisitor.getList_0().add_1($allbinaryLayer)
            $this.buildingSteeringVisitor.getPositionList_0().add_1($cellPosition)
        }
        if ((-not $this.getSteeringVisitorList_0().contains_1($this.buildingSteeringVisitor))) {
            $this.getSteeringVisitorList_0().add_1($this.buildingSteeringVisitor)
        }
    }
    [object] buildingChase_2($allbinaryLayer, $cellPosition) {
        return $this.associatedAdvancedRTSGameLayer.buildingChase_2($allbinaryLayer, $cellPosition)
        return $null
    }
}

class UnitWaypointBehavior2_BuildingSteeringVisitor : SteeringVisitor {
    [object] $positionList = $null

    [void] initFields_UnitWaypointBehavior2_BuildingSteeringVisitor() {
            $this.positionList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0() {
        $this.jinit_SteeringVisitor_0()
        $this.initFields_UnitWaypointBehavior2_BuildingSteeringVisitor()
        return $this
    }
        [object] visit_1($anyType) {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                if (($this.getList_0().size_0() -gt 0)) {
                    $allbinaryLayer = $this.getList_0().get_1(0)
                    $cellPosition = $this.getPositionList_0().get_1(0)
                    $clear = $this.buildingChase_2($allbinaryLayer, $cellPosition)
                    if ($clear) {
                        $this.getList_0().clear_0()
                        $this.positionList.clear_0()
                        return [NullUtil]::getInstance_0().NULL_OBJECT
                    }
                    return [BooleanFactory]::getInstance_0().FALSE
                }
                return [NullUtil]::getInstance_0().NULL_OBJECT
            } catch {
                $jcaughtN93327 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN93327, [Exception])) {
                    $e = $jcaughtN93327
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, 'visit', $e)
                return [NullUtil]::getInstance_0().NULL_OBJECT
                } else {
                    throw $jcaughtN93327
                }
            }
            return $null
        }
        [object] getPositionList_0() {
            return $this.positionList
            return $null
        }
}


