# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class BuildingRTSFormInput : RTSFormInput {
    [object] $isUnitProducer = $false
    [object] $buildOnPathGameNotificationEvent = $null
    [object] $spotTakenGameNotificationEvent = $null
    [object] $selectBuildSpotGameNotificationEvent = $null
    [object] $roadCollisionGameNotificationEvent = $null
    [object] $noMoneyGameNotificationEvent = $null
    [object] $buildingCollisionGameNotificationEvent = $null
    [object] $structureToCloseCollisionGameNotificationEvent = $null
    [object] $buildingGameNotificationEvent = $null
    [object] $mapEdgeGameNotificationEvent = $null
    [object] $dropCellPositionHistory = $null

    [void] initFields_BuildingRTSFormInput() {
        $this.dropCellPositionHistory = [DropCellPositionHistory]::getInstance_0()
    }
    [object] jinit_BuildingRTSFormInput_2($groupInterface, $isUnitProducer_l) {
        $this.jinit_RTSFormInput_1($groupInterface)
        $this.initFields_BuildingRTSFormInput()
        $this.isUnitProducer = $isUnitProducer_l
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.buildOnPathGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().BUILD_ON_PATH, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.spotTakenGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().SPOT_TAKEN, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.selectBuildSpotGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().SELECT_BUILD_SPOT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.roadCollisionGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().ROAD_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.noMoneyGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.buildingCollisionGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().BUILDING_COLLISION, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.structureToCloseCollisionGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().STRUCTURE_TO_CLOSE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.buildingGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().BUILDING, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.mapEdgeGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().MAP_EDGE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([RTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.buildOnPathGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.spotTakenGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.selectBuildSpotGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.roadCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.buildingCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.structureToCloseCollisionGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.buildingGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.mapEdgeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [void] processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) {
        ([RTSFormInput]$this).process_1($layerManager)
        $this.buildFromMotionInput_4($rtsPlayerLayerInterface, $layerManager, $item, $itemIndex)
    }
    [object] isPositionBlocked_0() {
        return $this.dropCellPositionHistory.isCellPositionWithDrop_1($this.getSelectedGeographicCellPosition_0())
        return $null
    }
    [object] isDemoLocked_1($item) {
        $factoryItem = $item
        $layerInterfaceFactoryInterface = $factoryItem.getLayerInterfaceFactoryInterface_0()
        if (([LockedUtil]::getInstance_0().isLocked_0() -and $layerInterfaceFactoryInterface.isDemoLocked_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] buildFromMotionInput_4($rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($commonStrings.START, $this, 'buildFromMotionInput')
        if (([JR]::isNull($layerManager))) {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        }
        $geographicMapCompositeInterface = $layerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if ($this.isDemoLocked_1($item)) {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            [LockedFeatureNotificationUtil]::getInstance_0().fireWithColor_1($geographicMapInterface.getForegroundBasicColor_0())
            return
        }
        $geographicMapCellPosition = $this.getSelectedGeographicCellPosition_0()
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            if ((-not $this.isPositionBlocked_0())) {
                $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($geographicMapCellPosition)
                $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0()
                if ((-not $raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType))) {
                    if (([JR]::eq($this.newUnconstructedRTSLayerInterfaceArray[$itemIndex], [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
                        $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex] = $this.getInstance_3($layerManager, $item, $geographicMapCellPosition)
                    } else {
                        $positionedLayer = $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex]
                        $cellPoint = $geographicMapCellPosition.getPoint_0()
                        $positionedLayer.setPosition_3($cellPoint.getX_0(), $cellPoint.getY_0(), $cellPoint.getZ_0())
                        $positionedLayer.geographicMapCellPositionAreaBase.update_1($geographicMapInterface)
                    }
                    $rtsLayer = $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex]
                    $this.attemptBuild_4($rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex)
                } else {
                    $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                    if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.buildOnPathGameNotificationEvent)
                    }
                }
            } else {
                $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.spotTakenGameNotificationEvent)
                }
            }
        } else {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.selectBuildSpotGameNotificationEvent)
            }
        }
    }
    [object] attemptBuild_4($rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Layer: ').append_1([StringUtil]::getInstance_0().toString_1($layerInterface)).toString_0(), $this, 'attemptBuild')
        $geographicMapCellPositionArea = $layerInterface.geographicMapCellPositionAreaBase
        $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if ((-not $this.isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface))) {
            return $false
        }
        $geographicMapCellType = $null
        $index = [JR]::i32($occupyList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $geographicMapCompositeInterface = $layerManager
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($occupyList.get_1($index))
            $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0()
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
            $this.add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface)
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
    [object] isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface) {
        $geographicMapCellPositionArea = $layerInterface.geographicMapCellPositionAreaBase
        $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if ($this.dropCellPositionHistory.anyCellPositionWithDrop_1($occupyList)) {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.buildingCollisionGameNotificationEvent)
            }
            return $false
        }
        if (($this.isUnitProducer -and $this.dropCellPositionHistory.anyCellPositionWithDrop_1($geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()))) {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.structureToCloseCollisionGameNotificationEvent)
            }
            return $false
        } else {
            if ($this.isSurroundingCellsOffMap_1($layerInterface)) {
                $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.mapEdgeGameNotificationEvent)
                }
                return $false
            }
        }
        return $true
        return $null
    }
    [void] add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface) {
        $geographicMapCellPositionArea = $layerInterface.geographicMapCellPositionAreaBase
        $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        $this.dropCellPositionHistory.addAll_2($occupyList, $layerInterface)
        $rtsPlayerGameInput = $rtsPlayerLayerInterface.getPlayerGameInput_0()
        $rtsPlayerGameInput.setSelectedRTSLayer_2($layerInterface, $this.getSelectedGeographicCellPosition_0())
        $layerManager.append_1($layerInterface)
        $rtsPlayerLayerInterface.add_1([BuildingSound]::getInstance_0())
        if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
            [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.buildingGameNotificationEvent)
        }
    }
    [object] isSurroundingCellsOffMap_1($layerInterface) {
        $geographicMapCellPositionArea = $layerInterface.geographicMapCellPositionAreaBase
        $occupyList = $geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        $surroundList = $geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
        $occupySize = $occupyList.size_0()
        $surroundSize = $surroundList.size_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('occupySize: ')
        $stringBuffer.appendint_1($occupySize)
        $stringBuffer.append_1(' surroundSize: ')
        $stringBuffer.appendint_1($surroundSize)
        $stringBuffer.append_1(' surroundList: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($surroundList))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'isSurroundingCellsOffMap')
        $isSurroundOffMap = $false
        if ((($occupySize -eq 1) -and ($surroundSize -ne 8))) {
            $isSurroundOffMap = $true
        } elseif ((($occupySize -eq 4) -and ($surroundSize -ne 12))) {
            $isSurroundOffMap = $true
        }
        if ((($occupySize -eq 0) -or $isSurroundOffMap)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


