# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class BuildingAdvancedRTSFormInput : BuildingRTSFormInput {
    [object] $atLeastOneHouseGameNotificationEvent = $null
    [object] $BUILD_BUILDING_RTS_LAYER_EVENT = $null

    [void] initFields_BuildingAdvancedRTSFormInput() {
        $this.BUILD_BUILDING_RTS_LAYER_EVENT = [RTSLayerEvent]::new().jinit_RTSLayerEvent_1([NullPathFindingLayer]::NULL_PATH_FINDING_LAYER)
    }
    [object] jinit_BuildingAdvancedRTSFormInput_2($groupInterface, $isUnitProducer_l) {
        $this.jinit_BuildingRTSFormInput_2($groupInterface, $isUnitProducer_l)
        $this.initFields_BuildingAdvancedRTSFormInput()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.atLeastOneHouseGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, 'Build At Least One House First', [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([BuildingRTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.atLeastOneHouseGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [object] isPositionBlocked_0() {
        if (([DropCellPositionHistory]::getInstance_0().isCellPositionWithDrop_1($this.getSelectedGeographicCellPosition_0()) -or [WaypointCellPositionHistory]::getInstance_0().isCellPositionWithDrop_1($this.getSelectedGeographicCellPosition_0()))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface) {
        $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface
        $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
        $totalHouses = $advancedPlayerOwnedRTSLayers.getHouseList_0().size_0()
        if ((($totalHouses -lt 1) -and ($layerInterface.getName_0().indexOf_1(' House') -lt 0))) {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.atLeastOneHouseGameNotificationEvent)
            }
            return $false
        }
        return ([BuildingRTSFormInput]$this).isBuildAttemptValid_2($rtsPlayerLayerInterface, $layerInterface)
        return $null
    }
    [void] add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface) {
        $this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer_1($layerInterface)
        [BuildingEventHandler]::getInstance_0().fireEvent_1($this.BUILD_BUILDING_RTS_LAYER_EVENT)
        if (($rtsPlayerLayerInterface).isLocalPlayer_0()) {
            [LocalPlayerBuildingEventHandler]::getInstance_0().fireEvent_1($this.BUILD_BUILDING_RTS_LAYER_EVENT)
        }
        ([BuildingRTSFormInput]$this).add_3($rtsPlayerLayerInterface, $layerManager, $layerInterface)
    }
}


