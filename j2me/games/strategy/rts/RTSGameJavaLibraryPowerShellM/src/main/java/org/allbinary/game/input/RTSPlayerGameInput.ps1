# Generated Code Do Not Modify
# package org.allbinary.game.input

class RTSPlayerGameInput : PlayerGameInput {
    [object] $inputProcessorArray = $null
    [object] $removeInputProcessorArray = $null
    [object] $inputList = $null
    [object] $isSingleKeyProcessing = $false
    [object] $gameCanvas = $null
    [object] $motionGestureInputList = $null
    [object] $scrollPlayerGameInput = $null
    [object] $selectedRTSLayerPlayerGameInput = $null
    [object] $towerInfoPaintable = $null
    [object] $rtsPlayerLayerInterface = $null
    [object] $layerPositionFinderInterface = $null
    [object] $selectedRtsFormInput = $null

    [void] initFields_RTSPlayerGameInput() {
        $this.inputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.removeInputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.isSingleKeyProcessing = ([Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS) -or [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_PRESS))
        $this.motionGestureInputList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.selectedRtsFormInput = [NullRTSFormInputFactory]::getInstance_0()
    }
    [object] jinit_RTSPlayerGameInput_7($gameCanvas_l, $inputList_l, $playerInputId_l, $towerInfoPaintable_l, $rtsPlayerLayerInterface_l, $layerPositionFinderInterface_l, $selectRTSLayerVisitorFactoryInterface) {
        $this.jinit_PlayerGameInput_3($inputList_l, [BasicArrayListD]::new().jinit_BasicArrayListD_0(), $playerInputId_l)
        $this.initFields_RTSPlayerGameInput()
        $this.initInputProcessors_0()
        $this.gameCanvas = $gameCanvas_l
        $this.inputList = $inputList_l
        $this.towerInfoPaintable = $towerInfoPaintable_l
        $this.rtsPlayerLayerInterface = $rtsPlayerLayerInterface_l
        $this.selectedRTSLayerPlayerGameInput = [SelectedRTSLayersPlayerGameInput]::new().jinit_SelectedRTSLayersPlayerGameInput_5($this.getRTSLayerInfoPaintable_0(), $this.getRtsPlayerLayerInterface_0(), $this.inputList, $playerInputId_l, $selectRTSLayerVisitorFactoryInterface)
        if ((-not [JR]::eq($this.rtsPlayerLayerInterface, [NullRTSLayer]::NULL_RTS_LAYER))) {
            $this.setSelectedRtsFormInput_1($this.rtsPlayerLayerInterface.getRTSFormInput_0())
        }
        $geographicMapCompositeInterface = $this.gameCanvas.getLayerManager_0()
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.scrollPlayerGameInput = [ScrollMapPlayerGameInput]::new().jinit_ScrollMapPlayerGameInput_3($geographicMapInterface, $this.inputList, $playerInputId_l)
        $this.layerPositionFinderInterface = $layerPositionFinderInterface_l
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        if ((-not [JR]::eq($this.selectedRtsFormInput, [NullRTSFormInputFactory]::getInstance_0()))) {
            $this.selectedRtsFormInput.setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        }
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onDisplayChangeEvent')
            $this.getRTSLayerInfoPaintable_0().update_0()
        } catch {
            $jcaughtN96376 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN96376, [Exception])) {
                $e = $jcaughtN96376
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onDisplayChangeEvent', $e)
            } else {
                throw $jcaughtN96376
            }
        }
    }
    [void] left_0() {
        $this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1([Canvas]::LEFT)
    }
    [void] right_0() {
        $this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1([Canvas]::RIGHT)
    }
    [void] initInputProcessors_0() {
        $this.inputProcessorArray[[Canvas]::LEFT] = [RTSPlayerLeftGameInputProcessor]::new().jinit_RTSPlayerLeftGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_NUM0] = $this.inputProcessorArray[[Canvas]::LEFT]
        $this.inputProcessorArray[[Canvas]::RIGHT] = [RTSPlayerRightGameInputProcessor]::new().jinit_RTSPlayerRightGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_POUND] = $this.inputProcessorArray[[Canvas]::RIGHT]
        $this.removeInputProcessorArray[[Canvas]::KEY_NUM1] = [RTSPlayerFireGameInputProcessor]::new().jinit_RTSPlayerFireGameInputProcessor_1($this)
        $this.removeInputProcessorArray[[Canvas]::KEY_NUM3] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        $this.removeInputProcessorArray[[Canvas]::KEY_NUM3] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        $this.removeInputProcessorArray[[Canvas]::LEFT] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        $this.removeInputProcessorArray[[Canvas]::RIGHT] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        $this.removeInputProcessorArray[[Canvas]::KEY_NUM0] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        $this.removeInputProcessorArray[[Canvas]::KEY_POUND] = $this.removeInputProcessorArray[[Canvas]::KEY_NUM1]
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
        [GameInputProcessorUtil]::init_1($this.removeInputProcessorArray)
    }
    [void] processInput_1($layerManager) {
        try {
            $this.processMotionInput_1($layerManager)
            $size = $this.inputList.size_0()
            $key = 0
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameKeyEvent = $this.inputList.get_1($index)
                $key = $gameKeyEvent.getKey_0()
                $this.getScrollPlayerGameInput_0().processInputKey_1($key)
                $this.getSelectedBuildingPlayerGameInput_0().processInputKey_1($key)
                $this.inputProcessorArray[$key].processEvent_2($layerManager, $gameKeyEvent)
                $this.removeInputProcessorArray[$key].processEvent_2($layerManager, $gameKeyEvent)
            }
            if ($this.isIsSingleKeyProcessing_0()) {
                $this.clear_0()
            } else {
                $this.update_0()
            }
        } catch {
            $jcaughtN97605 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN97605, [Exception])) {
                $e = $jcaughtN97605
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.PROCESS_INPUT, $e)
            } else {
                throw $jcaughtN97605
            }
        }
    }
    [void] processMotionInput_1($layerManager) {
    }
    [void] select_1($motionGestureEvent) {
        $point = $motionGestureEvent.getCurrentPoint_0()
        $geographicMapCompositeInterface = $this.gameCanvas.getLayerManager_0()
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $x = [JR]::i32($point.getX_0() + $allBinaryTiledLayer.getXP_0())
        $y = [JR]::i32($point.getY_0() + $allBinaryTiledLayer.getYP_0())
        $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($x, $y)
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            [SecondaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
            $layer = $this.layerPositionFinderInterface.getLayerInterface_1($geographicMapCellPosition)
            if (([JR]::eq($layer, [AllBinaryLayer]::NULL_ALLBINARY_LAYER))) {
                $layer = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
            } else {
                $geographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($layer.getXP_0(), $layer.getYP_0())
            }
            $foundRTSLayer = $layer
            $this.setSelectedRTSLayer_2($foundRTSLayer, $geographicMapCellPosition)
        } else {
            $commonLabels = [CommonLabels]::getInstance_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Off Of Map -').append_1($commonLabels.WIDTH_LABEL).appendint_1($allBinaryTiledLayer.getWidth_0()).append_1($commonLabels.HEIGHT_LABEL).appendint_1($allBinaryTiledLayer.getHeight_0()).toString_0(), $this, 'select')
        }
    }
    [void] setSelectedRTSLayer_2($rtsLayer, $geographicMapCellPosition) {
        $this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1($rtsLayer)
    }
    [void] paint_1($graphics) {
        $geographicMapCellPosition = $this.getSelectedRtsFormInput_0().getSelectedGeographicCellPosition_0()
        $geographicMapCompositeInterface = $this.gameCanvas.getLayerManager_0()
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $graphics.setColor_1([BasicColorFactory]::getInstance_0().GREEN.intValue_0())
        $list = $this.getSelectedBuildingPlayerGameInput_0().getPaintSelectedRTSLayersList_0()
        $width = 0
        $height = 0
        if (($list.size_0() -gt 0)) {
            $index = [JR]::i32($list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $rtsLayer = $list.get_1($index)
                $width = $rtsLayer.getWidth_0()
                $height = $rtsLayer.getHeight_0()
                $graphics.drawRect_4([JR]::i32($rtsLayer.getXP_0() - $allBinaryTiledLayer.getXP_0()), [JR]::i32($rtsLayer.getYP_0() - $allBinaryTiledLayer.getYP_0()), $width, $height)
            }
        } elseif ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $point = $geographicMapCellPosition.getPoint_0()
            $width = $allBinaryTiledLayer.getCellWidth_0()
            $height = $allBinaryTiledLayer.getCellHeight_0()
            $graphics.drawRect_4([JR]::i32($point.getX_0() - $allBinaryTiledLayer.getXP_0()), [JR]::i32($point.getY_0() - $allBinaryTiledLayer.getYP_0()), $width, $height)
        }
    }
    [void] updatePaintable_0() {
    }
    [object] getSelectedBuildingPlayerGameInput_0() {
        return $this.selectedRTSLayerPlayerGameInput
        return $null
    }
    [object] getSelectedRtsFormInput_0() {
        return $this.selectedRtsFormInput
        return $null
    }
    [void] setSelectedRtsFormInput_1($selectedRtsFormInput_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('RTSFormInput: ').append_1([StringUtil]::getInstance_0().toString_1($selectedRtsFormInput_l)).toString_0(), $this, 'setSelectedRtsFormInput')
        $this.selectedRtsFormInput = $selectedRtsFormInput_l
    }
    [object] getRtsPlayerLayerInterface_0() {
        return $this.rtsPlayerLayerInterface
        return $null
    }
    [object] getRTSLayerInfoPaintable_0() {
        return $this.towerInfoPaintable
        return $null
    }
    [object] getMotionGestureInputList_0() {
        return $this.motionGestureInputList
        return $null
    }
    [object] getGameCanvas_0() {
        return $this.gameCanvas
        return $null
    }
    [object] isIsSingleKeyProcessing_0() {
        return $this.isSingleKeyProcessing
        return $null
    }
    [object] getScrollPlayerGameInput_0() {
        return $this.scrollPlayerGameInput
        return $null
    }
}


