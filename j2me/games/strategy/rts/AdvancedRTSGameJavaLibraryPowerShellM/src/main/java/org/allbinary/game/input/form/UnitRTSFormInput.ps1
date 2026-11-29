# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class UnitRTSFormInput : RTSFormInput {
    [object] $noMoneyGameNotificationEvent = $null
    [object] $newUnitGameNotificationEvent = $null
    static [object] $DECAL_ID = $null

    static UnitRTSFormInput() {
        [UnitRTSFormInput]::DECAL_ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(23)
    }

    [void] initFields_UnitRTSFormInput() {
    }
    [object] jinit_UnitRTSFormInput_1($groupInterface) {
        $this.jinit_RTSFormInput_1($groupInterface)
        $this.initFields_UnitRTSFormInput()
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.noMoneyGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.newUnitGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NEW_UNIT, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        $this.getHashtable_0().put_2([WorkWaypoint]::ID, $smallIntegerSingletonFactory.getAt_1(50))
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([RTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.newUnitGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [void] processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) {
        ([RTSFormInput]$this).process_1($layerManager)
        $associatedRtsLayer2 = $associatedRtsLayer
        $geographicMapCellPositionArea = $associatedRtsLayer2.geographicMapCellPositionAreaBase
        $geographicMapCellPosition = $geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition_0()
        $this.getHashtable_0().put_2([Layer]::ID, $associatedRtsLayer)
        $this.getHashtable_0().put_2([UnitRTSFormInput]::DECAL_ID, ($rtsPlayerLayerInterface).getDecalBasicColor_0())
        if (([JR]::eq($this.newUnconstructedRTSLayerInterfaceArray[$itemIndex], [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex] = $this.getInstance_3($layerManager, $item, $geographicMapCellPosition)
        } else {
            $selectedCellPoint = $geographicMapCellPosition.getPoint_0()
            $positionedLayer = $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex]
            $positionedLayer.setPosition_3($selectedCellPoint.getX_0(), $selectedCellPoint.getY_0(), $positionedLayer.getZP_0())
            $geographicMapCompositeInterface = $positionedLayer.allBinaryGameLayerManagerP
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $positionedLayer.geographicMapCellPositionAreaBase.update_1($geographicMapInterface)
        }
        $cellPoint = $geographicMapCellPosition.getMidPoint_0()
        $rtsLayer = $this.newUnconstructedRTSLayerInterfaceArray[$itemIndex]
        $rtsLayer.setPosition_3([JR]::i32($cellPoint.getX_0() - $rtsLayer.getHalfWidth_0()), [JR]::i32($cellPoint.getY_0() - $rtsLayer.getHalfHeight_0()), $rtsLayer.getZP_0())
        $this.attemptBuild_5($associatedRtsLayer2, $rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex)
    }
    [void] attemptBuild_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) {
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
            $rtsPlayerLayerInterface.add_1([BuildingSound]::getInstance_0())
            $capital.removeMoney_1($cost)
            [AssignWaypointsUtil]::getInstance_0().set_2($layerInterface, $associatedRtsLayer)
            $layerManager.appendAt_2($layerInterface, [PlayersSingletonFactory]::total)
            $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface
            $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
            $advancedPlayerOwnedRTSLayers.addUnit_1($layerInterface)
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.newUnitGameNotificationEvent)
            }
        } else {
            $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
            if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.noMoneyGameNotificationEvent)
            }
        }
    }
}


