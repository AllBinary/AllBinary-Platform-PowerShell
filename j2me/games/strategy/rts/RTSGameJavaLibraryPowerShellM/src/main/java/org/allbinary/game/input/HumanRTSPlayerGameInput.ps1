# Generated Code Do Not Modify
# package org.allbinary.game.input

class HumanRTSPlayerGameInput : RTSPlayerGameInput {
    static [string] $jinterfaces = ' BaseMotionGestureEventListener '
    [object] $isDragging = $false
    [object] $gameStateFactory = $null
    [object] $rectangleCollisionUtil = $null
    [object] $touchMotionGestureFactory = $null
    [object] $PRESSED = $null
    [object] $RELEASED = $null
    [object] $touchButtonsBuilderFactory = $null
    [object] $notYoursGameNotificationEvent = $null
    [object] $selectedRtsLayer = $null
    [object] $startPoint = $null
    [object] $endPoint = $null
    [object] $POSSIBLE = $null
    [object] $AT = $null
    [object] $METHOD = $null
    [object] $ADDING = $null
    [object] $SPACE = $null
    [object] $multiSelectPaintable = $null

    [void] initFields_HumanRTSPlayerGameInput() {
        $this.isDragging = $false
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $this.touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
        $this.PRESSED = $this.touchMotionGestureFactory.PRESSED
        $this.RELEASED = $this.touchMotionGestureFactory.RELEASED
        $this.selectedRtsLayer = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        $this.startPoint = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.endPoint = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.POSSIBLE = 'Possible: '
        $this.AT = 'At: '
        $this.METHOD = 'makeSelection'
        $this.ADDING = 'Adding: '
        $this.SPACE = [CommonSeps]::getInstance_0().SPACE
        $this.multiSelectPaintable = [MultiSelectPaintable]::new().jinit_MultiSelectPaintable_0()
    }
    [object] jinit_HumanRTSPlayerGameInput_8($gameCanvas_l, $inputList_l, $playerInputId_l, $towerInfoPaintable_l, $rtsPlayerLayerInterface_l, $layerPositionFinderInterface_l, $selectRTSLayerVisitorFactoryInterface, $touchButtonsBuilderFactory_l) {
        $this.jinit_RTSPlayerGameInput_7($gameCanvas_l, $inputList_l, $playerInputId_l, $towerInfoPaintable_l, $rtsPlayerLayerInterface_l, $layerPositionFinderInterface_l, $selectRTSLayerVisitorFactoryInterface)
        $this.initFields_HumanRTSPlayerGameInput()
        $this.touchButtonsBuilderFactory = $touchButtonsBuilderFactory_l
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.notYoursGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NOT_YOURS, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        [BasicMotionGesturesHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.notYoursGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [object] processDraggingMotionInput_1($layerManager) {
        $motionGestureEvent = $this.getMotionGestureInputList_0().get_1([JR]::i32($this.getMotionGestureInputList_0().size_0() - 1))
        $motionGestureInput = $motionGestureEvent.getMotionGesture_0()
        $rtsFormInput = $this.getSelectedRtsFormInput_0()
        if (([JR]::eq($motionGestureInput, $this.PRESSED))) {
            $point = $motionGestureEvent.getCurrentPoint_0()
            if ($this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1($point)) {
                $this.isDragging = $rtsFormInput.processSticky_4($this.getSelectedRtsLayer_0(), $this.getRtsPlayerLayerInterface_0(), $layerManager, $point)
            }
        } elseif (([JR]::eq($motionGestureInput, $this.RELEASED))) {
            $point = $motionGestureEvent.getCurrentPoint_0()
            if ($this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1($point)) {
                $rtsFormInput.processAtPoint_4($this.getSelectedRtsLayer_0(), $this.getRtsPlayerLayerInterface_0(), $layerManager, $point)
            } elseif ($rtsFormInput.isStickyItemSelected_0()) {
                $previousRtsFormInput = $rtsFormInput
                $this.select_1($motionGestureEvent)
                $this.getSelectedBuildingPlayerGameInput_0().selectAllPreselected_0()
                $previousRtsFormInput.processAtPoint_4($this.getSelectedRtsLayer_0(), $this.getRtsPlayerLayerInterface_0(), $layerManager, $point)
                $this.getSelectedBuildingPlayerGameInput_0().deselectAllPreselected_0()
            } else {
                $this.select_1($motionGestureEvent)
            }
            $rtsFormInput.setStickyItemSelected_1($false)
            $rtsFormInput.setSelectedStickyItem_1([ABCustomItem]::getNullInstance_0())
            $rtsFormInput.setSelectedStickyItemIndex_1([JR]::i32(-1))
            return $true
        }
        return $false
        return $null
    }
    [void] makeSelection_0() {
        $rtsLayerList = $this.getRtsPlayerLayerInterface_0().getPlayerOwnedRTSLayers_0().rtsLayerList
        $rectX1 = $this.startPoint.getX_0()
        $rectY1 = $this.startPoint.getY_0()
        $rectX2 = $this.endPoint.getX_0()
        $rectY2 = $this.endPoint.getY_0()
        if (($rectX1 -gt $rectX2)) {
            $rectX2 = $rectX1
            $rectX1 = $this.endPoint.getX_0()
        }
        if (($rectY1 -gt $rectY2)) {
            $rectY2 = $rectY1
            $rectY1 = $this.endPoint.getY_0()
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.AT)
        $stringBuffer.appendint_1($rectX1)
        $stringBuffer.append_1($this.SPACE)
        $stringBuffer.appendint_1($rectY1)
        $stringBuffer.append_1($this.SPACE)
        $stringBuffer.appendint_1($rectX2)
        $stringBuffer.append_1($this.SPACE)
        $stringBuffer.appendint_1($rectY2)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD)
        $rtsLayer = $null
        $index = [JR]::i32($rtsLayerList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $rtsLayerList.get_1($index)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $viewPosition = $rtsLayer.getViewPosition_0()
            $stringBuffer.append_1($this.POSSIBLE)
            $stringBuffer.append_1($rtsLayer.getName_0())
            $stringBuffer.append_1($this.SPACE)
            $stringBuffer.append_1($this.AT)
            $stringBuffer.appendint_1(([JR]::i32($viewPosition.getX_0() + $rtsLayer.getHalfWidth_0())))
            $stringBuffer.append_1($this.SPACE)
            $stringBuffer.appendint_1(([JR]::i32($viewPosition.getY_0() + $rtsLayer.getHalfHeight_0())))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD)
            if ($this.rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, [JR]::i32($viewPosition.getX_0() + $rtsLayer.getHalfWidth_0()), [JR]::i32($viewPosition.getY_0() + $rtsLayer.getHalfHeight_0()))) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.ADDING).append_1($rtsLayer.getName_0()).toString_0(), $this, $this.METHOD)
                $rtsLayer.select_0()
                $this.getSelectedBuildingPlayerGameInput_0().addSelectedRTSLayer_1($rtsLayer)
            }
        }
        $gameLayer = $this.getSelectedBuildingPlayerGameInput_0().getLastSelectedRtsLayer_0()
        if ((-not [JR]::eq($gameLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $lastRTSLayer = $gameLayer
            if ((-not [JR]::eq($lastRTSLayer.getScrollSelectionForm_0(), [ScrollSelectionForm]::getNullScrollSelectionForm_0()))) {
                $this.updateForm_2($lastRTSLayer.getScrollSelectionForm_0(), $lastRTSLayer.getRTSFormInput_0())
                $this.setSelectedRtsLayer_1($lastRTSLayer)
            }
        }
        $this.updatePaintable_0()
    }
    [void] processSelectionBoxMotionInput_1($layerManager) {
        $index = [JR]::i32($this.getMotionGestureInputList_0().size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $motionGestureEvent = $this.getMotionGestureInputList_0().get_1($index)
            $motionGestureInput = $motionGestureEvent.getMotionGesture_0()
            $point = $motionGestureEvent.getCurrentPoint_0()
            if (([JR]::eq($motionGestureInput, $this.touchMotionGestureFactory.PRESSED))) {
                $this.startPoint = $point
                $this.endPoint = $point
            } elseif (([JR]::eq($motionGestureInput, $this.touchMotionGestureFactory.RELEASED))) {
                $this.endPoint = $point
                $this.makeSelection_0()
                $this.startPoint = [PointFactory]::getInstance_0().ZERO_ZERO
                $this.endPoint = [PointFactory]::getInstance_0().ZERO_ZERO
            } else {
                $this.endPoint = $point
            }
        }
    }
    [void] processMotionInput_1($layerManager) {
        if (($this.getMotionGestureInputList_0().size_0() -gt 0)) {
            $endDrag = $this.processDraggingMotionInput_1($layerManager)
            if ((-not $this.isDragging)) {
                $this.processSelectionBoxMotionInput_1($layerManager)
            }
            if ($endDrag) {
                $this.isDragging = $false
            }
        }
        $this.getMotionGestureInputList_0().clear_0()
    }
    [void] setSelectedRtsFormInput_1($selectedRtsFormInput_l) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START).append_1([StringUtil]::getInstance_0().toString_1($selectedRtsFormInput_l)).toString_0(), $this, 'setSelectedRtsFormInput')
        ([RTSPlayerGameInput]$this).setSelectedRtsFormInput_1($selectedRtsFormInput_l)
        $this.setSelectedRtsLayer_1([CollidableDestroyableDamageableLayer]::getNullInstance_0())
    }
    [void] updateFormForLayer_1($rtsLayer) {
        $scrollSelectionForm = $rtsLayer.getScrollSelectionForm_0()
        if (((-not [JR]::eq($scrollSelectionForm, [ScrollSelectionForm]::getNullScrollSelectionForm_0())) -and ([JR]::eq($this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], $rtsLayer.getGroupInterface_0()[0])))) {
            $this.updateForm_2($scrollSelectionForm, $rtsLayer.getRTSFormInput_0())
            $this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1([CollidableDestroyableDamageableLayer]::getNullInstance_0())
            $this.setSelectedRtsLayer_1($rtsLayer)
        } else {
            $this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1($this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
            $this.setSelectedRtsFormInput_1($this.getRtsPlayerLayerInterface_0().getRTSFormInput_0())
            $this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1([CollidableDestroyableDamageableLayer]::getNullInstance_0())
        }
    }
    [void] updateForm_2($scrollSelectionForm, $rtfFormInput) {
        $this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1($scrollSelectionForm)
        $this.setSelectedRtsFormInput_1($rtfFormInput)
    }
    [void] setSelectedRTSLayer_2($rtSLayer, $geographicMapCellPosition) {
        if (((-not [JR]::eq($rtSLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())) -and (-not [JR]::eq($this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], $rtSLayer.getGroupInterface_0()[0])))) {
            $this.getRtsPlayerLayerInterface_0().add_1([ErrorSound]::getInstance_0())
            [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.notYoursGameNotificationEvent)
            return
        }
        $gameCanvas_l = $this.getGameCanvas_0()
        if ((-not [JR]::eq($rtSLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.getRtsPlayerLayerInterface_0().add_1([SelectBuildingSound]::getInstance_0())
            $rtsLayer = $rtSLayer
            $rtsLayer.select_0()
            $this.updateFormForLayer_1($rtsLayer)
            if (([JR]::eq($gameCanvas_l.getGameState_0(), $this.gameStateFactory.PLAYING_GAME_STATE))) {
                if ($rtsLayer.isSelfUpgradeable_0()) {
                    $gameCanvas_l.updateCurrentTouchInputFactory_1([RTSTouchButtonsBuilder]::new().jinit_RTSTouchButtonsBuilder_0())
                } else {
                    $gameCanvas_l.updateCurrentTouchInputFactory_1([NoBuildingSelectedTouchButtonsBuilder]::new().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
                }
            } else {
                $endLevelTouchButtonsBuilder = [EndLevelTouchButtonsBuilder]::new().jinit_EndLevelTouchButtonsBuilder_0()
                if ((-not [JR]::isNull($this.touchButtonsBuilderFactory))) {
                    $endLevelTouchButtonsBuilder.add_1($this.touchButtonsBuilderFactory.getInstance_0())
                }
                $gameCanvas_l.updateCurrentTouchInputFactory_1($endLevelTouchButtonsBuilder)
            }
        } else {
            $this.logUtil.putF_3('Set Player Default Form', $this, 'setSelectedRTSLayer')
            $this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1($this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
            $this.setSelectedRtsFormInput_1($this.getRtsPlayerLayerInterface_0().getRTSFormInput_0())
            $this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1([CollidableDestroyableDamageableLayer]::getNullInstance_0())
            if (([JR]::eq($gameCanvas_l.getGameState_0(), $this.gameStateFactory.PLAYING_GAME_STATE))) {
                $gameCanvas_l.updateCurrentTouchInputFactory_1([NoBuildingSelectedTouchButtonsBuilder]::new().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
            } else {
                $endLevelNoBuildingSelectedTouchButtonsBuilder = [EndLevelNoBuildingSelectedTouchButtonsBuilder]::new().jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0()
                if ((-not [JR]::isNull($this.touchButtonsBuilderFactory))) {
                    $endLevelNoBuildingSelectedTouchButtonsBuilder.add_1($this.touchButtonsBuilderFactory.getInstance_0())
                }
                $gameCanvas_l.updateCurrentTouchInputFactory_1($endLevelNoBuildingSelectedTouchButtonsBuilder)
            }
        }
        $this.getSelectedRtsFormInput_0().setSelectedGeographicCellPosition_1($geographicMapCellPosition)
        $this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1($rtSLayer)
        $this.updatePaintable_0()
    }
    [void] updatePaintable_0() {
        $list = $this.getSelectedBuildingPlayerGameInput_0().getSelectedBasicArrayList_0()
        if (($list.size_0() -gt 1)) {
            $geographicMapCompositeInterface = $this.getGameCanvas_0()
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $this.multiSelectPaintable.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
            $this.multiSelectPaintable.update_1($list)
            $this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1($this.multiSelectPaintable)
        } elseif (($list.size_0() -eq 1)) {
            $rtsLayer = $list.get_1(0)
            $this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1($rtsLayer.createHudPaintable_0())
        } else {
            $this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoInit_1([NullInitUpdatePaintable]::getInstance_0())
        }
    }
    [void] paint_1($graphics) {
        ([RTSPlayerGameInput]$this).paint_1($graphics)
        if (((-not [JR]::eq($this.startPoint, [PointFactory]::getInstance_0().ZERO_ZERO)) -and (-not [JR]::eq($this.endPoint, [PointFactory]::getInstance_0().ZERO_ZERO)))) {
            $graphics.setColor_1([BasicColorFactory]::getInstance_0().RED.intValue_0())
            $rectX1 = $this.startPoint.getX_0()
            $rectY1 = $this.startPoint.getY_0()
            $rectX2 = $this.endPoint.getX_0()
            $rectY2 = $this.endPoint.getY_0()
            if (($rectX1 -gt $rectX2)) {
                $rectX2 = $rectX1
                $rectX1 = $this.endPoint.getX_0()
            }
            if (($rectY1 -gt $rectY2)) {
                $rectY2 = $rectY1
                $rectY1 = $this.endPoint.getY_0()
            }
            $graphics.drawRect_4($rectX1, $rectY1, [JR]::i32($rectX2 - $rectX1), [JR]::i32($rectY2 - $rectY1))
        }
    }
    [void] onMotionGestureEvent_1($motionGestureEvent) {
        $this.getMotionGestureInputList_0().add_1($motionGestureEvent)
    }
    [void] onScrolledMotionGestureEvent_1($motionGestureEvent) {
    }
    [object] getSelectedRtsLayer_0() {
        return $this.selectedRtsLayer
        return $null
    }
    [void] setSelectedRtsLayer_1($selectedRtsLayer_l) {
        $this.selectedRtsLayer = $selectedRtsLayer_l
    }
}


