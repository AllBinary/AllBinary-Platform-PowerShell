# Generated Code Do Not Modify
# package org.allbinary.game.input

class SelectedRTSLayersPlayerGameInput : PlayerGameInput {
    [object] $inputProcessorArray = $null
    [object] $list = $null
    [object] $isSingleKeyProcessing = $false
    [object] $selectedRTSLayersList = $null
    [object] $preSelectedRTSLayersList = $null
    [object] $paintSelectedRTSLayersList = $null
    [object] $rtsPlayerLayerInterface = $null
    [object] $selectRTSLayerVisitorInterface = $null
    [object] $upgradeGameNotificationEvent = $null
    [object] $noMoneyGameNotificationEvent = $null
    [object] $downgradeGameNotificationEvent = $null

    [void] initFields_SelectedRTSLayersPlayerGameInput() {
        $this.inputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.isSingleKeyProcessing = ([Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS) -or [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_PRESS))
        $this.selectedRTSLayersList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.preSelectedRTSLayersList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.paintSelectedRTSLayersList = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
    }
    [object] jinit_SelectedRTSLayersPlayerGameInput_5($towerInfoPaintable, $rtsPlayerLayerInterface_l, $list_l, $playerInputId_l, $selectRTSLayerVisitorFactoryInterface) {
        $this.jinit_PlayerGameInput_3($list_l, [BasicArrayListD]::new().jinit_BasicArrayListD_0(), $playerInputId_l)
        $this.initFields_SelectedRTSLayersPlayerGameInput()
        $this.initInputProcessors_0()
        $this.rtsPlayerLayerInterface = $rtsPlayerLayerInterface_l
        $this.list = $list_l
        $this.selectRTSLayerVisitorInterface = $selectRTSLayerVisitorFactoryInterface.create_1($this)
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.upgradeGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().UPGRADE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.noMoneyGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NO_MONEY, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        $this.downgradeGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().DOWNGRADE, $smallIntegerSingletonFactory.getAt_1(2), $basicColorFactory.PINK, [BooleanFactory]::getInstance_0().FALSE)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.upgradeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
        $this.downgradeGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [object] isSelected_1($rtsLayer) {
        if ($this.selectedRTSLayersList.contains_1($rtsLayer)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] upgrade_0() {
        $anyChanged = $false
        $index = [JR]::i32($this.selectedRTSLayersList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $this.selectedRTSLayersList.get_1($index)
            if ($rtsLayer.isUpgradeable_0()) {
                $capital = $this.rtsPlayerLayerInterface.getCapital_0()
                $upgradeCost = $rtsLayer.getUpgradeCost_0()
                if (($upgradeCost -le $capital.getTotalMoney_0())) {
                    $anyChanged = $true
                    $this.rtsPlayerLayerInterface.add_1([UpgradeSound]::getInstance_0())
                    $rtsLayer.upgrade_0()
                    $capital.removeMoney_1($upgradeCost)
                    if ((-not $this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.upgradeGameNotificationEvent)
                    }
                } else {
                    $this.rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                    if ((-not $this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.noMoneyGameNotificationEvent)
                    }
                }
            }
        }
        if ($anyChanged) {
            $rtsPlayerGameInput = ($this.rtsPlayerLayerInterface.getPlayerGameInput_0())
            $rtsPlayerGameInput.updatePaintable_0()
        }
    }
    [void] downgrade_0() {
        $anyChanged = $false
        $index = $this.selectedRTSLayersList.size_0()
        for (; ((--$index) -ge 0); ) {
            $rtsLayer = $this.selectedRTSLayersList.get_1($index)
            if ($rtsLayer.isDowngradeable_0()) {
                $anyChanged = $true
                $this.rtsPlayerLayerInterface.add_1([DowngradeSound]::getInstance_0())
                $downgradeCost = $rtsLayer.getDowngradeCost_0()
                $rtsLayer.downgrade_0()
                $capital = $this.rtsPlayerLayerInterface.getCapital_0()
                $capital.addMoney_1($downgradeCost)
                if ((-not $this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.downgradeGameNotificationEvent)
                }
            }
        }
        if ($anyChanged) {
            $rtsPlayerGameInput = ($this.rtsPlayerLayerInterface.getPlayerGameInput_0())
            $rtsPlayerGameInput.updatePaintable_0()
        }
    }
    [void] initInputProcessors_0() {
        $this.inputProcessorArray[[Canvas]::KEY_NUM1] = [SelectedRTSLayersPlayerUpgradeGameInputProcessor]::new().jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_NUM3] = [SelectedRTSLayersPlayerDowngradeGameInputProcessor]::new().jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1($this)
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
    }
    [void] processInputKey_1($key) {
        if ((-not [JR]::isNull($this.selectedRTSLayersList))) {
            $this.inputProcessorArray[$key].processEvent_2([AllBinaryGameLayerManager]::getNullInstance_0(), [GameKeyEvent]::NONE)
        }
    }
    [void] processInput_1($layerManager) {
        try {
            $size = $this.list.size_0()
            $key = 0
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameKeyEvent = $this.list.get_1($index)
                $key = $gameKeyEvent.getKey_0()
                $this.processInputKey_1($key)
            }
            if ($this.isSingleKeyProcessing) {
                $this.clear_0()
            } else {
                $this.update_0()
            }
        } catch {
            $jcaughtN92521 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92521, [Exception])) {
                $e = $jcaughtN92521
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.PROCESS_INPUT, $e)
            } else {
                throw $jcaughtN92521
            }
        }
    }
    [object] getSelectedBasicArrayList_0() {
        return $this.selectedRTSLayersList
        return $null
    }
    [void] addSelectedRTSLayer_1($selectedLayer) {
        $this.paintSelectedRTSLayersList = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        if (([JR]::eq($selectedLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.deselectAll_0()
            $this.selectedRTSLayersList.clear_0()
        } else {
            if ((-not $this.selectedRTSLayersList.contains_1($selectedLayer))) {
                $this.selectedRTSLayersList.add_1($selectedLayer)
            }
        }
        $this.paintSelectedRTSLayersList = $this.selectedRTSLayersList
    }
    [void] setSelectedRTSLayer_1($selectedLayer) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Selected Layer: ')
        if ((-not [JR]::isNull($selectedLayer))) {
            $stringBuffer.append_1($selectedLayer.getName_0())
        }
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'setSelectedRTSLayer')
        $this.paintSelectedRTSLayersList = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.selectRTSLayerVisitorInterface.visit_1($selectedLayer)
        $this.deselectAll_0()
        if (($this.selectedRTSLayersList.size_0() -gt 0)) {
            $this.getPreSelectedRTSLayersList_0().clear_0()
            $tempList = $this.getPreSelectedRTSLayersList_0()
            $this.preSelectedRTSLayersList = $this.selectedRTSLayersList
            $this.selectedRTSLayersList = $tempList
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Preselected: ').append_1($this.preSelectedRTSLayersList.toString_0()).toString_0(), $this, 'setSelectedRTSLayer')
        }
        if ((-not [JR]::eq($selectedLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $this.selectedRTSLayersList.add_1($selectedLayer)
        }
        $this.paintSelectedRTSLayersList = $this.selectedRTSLayersList
    }
    [object] getLastSelectedRtsLayer_0() {
        if ($this.isAnyRTSLayerSelected_0()) {
            return $this.selectedRTSLayersList.get_1([JR]::i32($this.selectedRTSLayersList.size_0() - 1))
        } else {
            return [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        }
        return $null
    }
    [void] selectAllPreselected_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Select all Preselected: ')
        $stringBuffer.append_1($this.preSelectedRTSLayersList.toString_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selectAllPreselected')
        $index = [JR]::i32($this.preSelectedRTSLayersList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $this.preSelectedRTSLayersList.get_1($index)
            $rtsLayer.select_0()
        }
    }
    [void] deselectAllPreselected_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Deselect all Preselected: ')
        $stringBuffer.append_1($this.preSelectedRTSLayersList.toString_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'deselectAllPreselected')
        $index = [JR]::i32($this.preSelectedRTSLayersList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $this.preSelectedRTSLayersList.get_1($index)
            $rtsLayer.deselect_0()
        }
        $this.preSelectedRTSLayersList.clear_0()
    }
    [void] deselectAll_0() {
        $index = [JR]::i32($this.selectedRTSLayersList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $this.selectedRTSLayersList.get_1($index)
            $rtsLayer.deselect_0()
        }
    }
    [object] isAnyRTSLayerSelected_0() {
        if (($this.selectedRTSLayersList.size_0() -eq 0)) {
            return $false
        }
        return $true
        return $null
    }
    [object] getPaintSelectedRTSLayersList_0() {
        return $this.paintSelectedRTSLayersList
        return $null
    }
    [object] getPreSelectedRTSLayersList_0() {
        return $this.preSelectedRTSLayersList
        return $null
    }
}


