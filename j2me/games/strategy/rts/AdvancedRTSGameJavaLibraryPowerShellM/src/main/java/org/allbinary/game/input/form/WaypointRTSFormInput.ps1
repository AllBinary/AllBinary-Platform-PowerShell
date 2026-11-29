# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class WaypointRTSFormInput : RTSFormInput {
    [object] $WAYPOINT_EVENT = $null
    [object] $dragToSpotGameNotificationEvent = $null
    [object] $spotTakenGameNotificationEvent = $null
    [object] $buildingCollisionGameNotificationEvent = $null
    [object] $roadCollisionGameNotificationEvent = $null
    [object] $newWaypointGameNotificationEvent = $null
    [object] $noMoneyGameNotificationEvent = $null
    [object] $isPrimaryWaypointCreator = $false
    [object] $stickyAssociatedRtsLayer = $null

    [void] initFields_WaypointRTSFormInput() {
        $this.WAYPOINT_EVENT = [RTSLayerEvent]::new().jinit_RTSLayerEvent_1([NullRTSLayer]::NULL_RTS_LAYER)
        $this.stickyAssociatedRtsLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
    }
    [object] jinit_WaypointRTSFormInput_2($groupInterface, $isPrimaryWaypointCreator_l) {
        $this.jinit_RTSFormInput_1($groupInterface)
        $this.initFields_WaypointRTSFormInput()
        $this.isPrimaryWaypointCreator = $isPrimaryWaypointCreator_l
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.dragToSpotGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().DRAG_TO_SPOT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.spotTakenGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().SPOT_TAKEN, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.buildingCollisionGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().BUILDING_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.roadCollisionGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().ROAD_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.newWaypointGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NEW_WAYPOINT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.noMoneyGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([RTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.dragToSpotGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.spotTakenGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.buildingCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.roadCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.newWaypointGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [void] processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) {
        ([RTSFormInput]$this).process_1($layerManager)
        if (($this.isStickyItemSelected_0() -or ([JR]::eq($associatedRtsLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())))) {
            if (($this.isStickyItemSelected_0() -and ([JR]::eq($associatedRtsLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())))) {
                $geographicMapCompositeInterface = $layerManager
                $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
                $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
                $x = [JR]::i32($point.getX_0() + $allBinaryTiledLayer.getXP_0())
                $y = [JR]::i32($point.getY_0() + $allBinaryTiledLayer.getYP_0())
                $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($x, $y)
                $this.processCellPosition_3($rtsPlayerLayerInterface, $layerManager, $geographicMapCellPosition)
            } else {
                if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.dragToSpotGameNotificationEvent)
                }
            }
        } else {
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.spotTakenGameNotificationEvent)
            }
        }
    }
    [void] processCellPosition_3($rtsPlayerLayerInterface, $layerManager, $geographicMapCellPosition) {
        $itemIndex = $this.getSelectedStickyItemIndex_0()
        if (([JR]::eq($this.newUnconstructedRTSLayerInterfaceArray[$itemIndex], [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex] = $this.getInstance_3($layerManager, $this.getSelectedStickyItem_0(), $geographicMapCellPosition)
        } else {
            $cellPoint = $geographicMapCellPosition.getPoint_0()
            $rtsLayer = $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex]
            $rtsLayer.setPosition_3($cellPoint.getX_0(), $cellPoint.getY_0(), $rtsLayer.getZP_0())
            $geographicMapCompositeInterface = $rtsLayer.allBinaryGameLayerManagerP
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $rtsLayer.geographicMapCellPositionAreaBase.update_1($geographicMapInterface)
        }
        $this.attemptBuild_4($rtsPlayerLayerInterface, $layerManager, $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex], $itemIndex)
    }
    [void] processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) {
        $this.logUtil.putF_3(('Set Sticking Item: ' + [JR]::str($item)), $this, 'processSticky')
        $this.setSelectedStickyItem_1($item)
        $this.setSelectedStickyItemIndex_1($index)
        $this.setStickyItemSelected_1($true)
        $this.stickyAssociatedRtsLayer = $associatedRtsLayer
        $this.getHashtable_0().put_2([Layer]::ID, $associatedRtsLayer)
    }
    [object] attemptBuild_4($rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) {
        $this.logUtil.putF_3(('Layer: ' + [JR]::str($layerInterface)), $this, 'attemptBuild')
        if (([JR]::isNull($layerInterface))) {
            $this.logUtil.put_4('Layer was null', $this, 'attemptBuild', [Exception]::new().jinit_Exception_0())
            return $false
        }
        $geographicMapCellPositionArea = $layerInterface.geographicMapCellPositionAreaBase
        $list = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if (([DropCellPositionHistory]::getInstance_0().anyCellPositionWithDrop_1($list) -or [WaypointCellPositionHistory]::getInstance_0().anyCellPositionWithDrop_1($list))) {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.buildingCollisionGameNotificationEvent)
            }
            return $false
        }
        $geographicMapCompositeInterface = $layerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0()
        $geographicMapCellType = $null
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($list.get_1($index))
            if ($raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType)) {
                $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.roadCollisionGameNotificationEvent)
                }
                return $false
            }
        }
        $cost = $layerInterface.getCost_0()
        $capital = $rtsPlayerLayerInterface.getCapital_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Trying to Build: ')
        $stringBuffer.append_1($layerInterface.getName_0())
        $stringBuffer.append_1(' for: $')
        $stringBuffer.appendint_1($cost)
        $stringBuffer.append_1(' with ')
        $stringBuffer.appendint_1($capital.getTotalMoney_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'attemptBuild')
        if (($cost -le $capital.getTotalMoney_0())) {
            $layerInterface.construct_1($rtsPlayerLayerInterface)
            $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex] = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
            $capital.removeMoney_1($cost)
            [WaypointCellPositionHistory]::getInstance_0().addList_2($list, $layerInterface)
            $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($layerInterface.getXP_0(), $layerInterface.getYP_0())
            $waypointLayer = $layerInterface
            $this.addWayPoint_1($waypointLayer)
            $rtsPlayerGameInput = $rtsPlayerLayerInterface.getPlayerGameInput_0()
            $rtsPlayerGameInput.setSelectedRTSLayer_2($layerInterface, $geographicMapCellPosition)
            $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface
            $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0().addWaypoint_1($layerInterface)
            $layerManager.append_1($layerInterface)
            $waypointAvancedRTSGameLayer = $waypointLayer
            $rtsPlayerLayerInterface.add_1($waypointAvancedRTSGameLayer.getWaypointBehavior_0().getWaypoint_0().getSound_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.newWaypointGameNotificationEvent)
            }
            return $true
        } else {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.noMoneyGameNotificationEvent)
            }
            return $false
        }
        return $null
    }
    [void] addWayPoint_1($layerInterface) {
        $stickyAssociatedAdvandedRtsLayer = $this.stickyAssociatedRtsLayer
        $list = $stickyAssociatedAdvandedRtsLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
        [RTSLayerUtil]::getInstance_0().destroyAndClear_1($list)
        $list.add_1($layerInterface)
        if ($this.isPrimaryWaypointCreator) {
            [PrimaryWaypointHelper]::getInstance_0().setWaypointLayer_1($layerInterface)
        }
        $this.WAYPOINT_EVENT.setRtsLayer_1($layerInterface)
        [WaypointEventHandlerFactory]::getInstance_1($layerInterface.getGroupInterface_0()[0]).fireEvent_1($this.WAYPOINT_EVENT)
    }
}


