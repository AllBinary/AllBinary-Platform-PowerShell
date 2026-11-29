# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class TechRTSFormInput : RTSFormInput {
    [object] $EVENT = $null
    [object] $noMoneyGameNotificationEvent = $null

    [void] initFields_TechRTSFormInput() {
        $this.EVENT = [AllBinaryEventObject]::new().jinit_AllBinaryEventObject_1($this)
    }
    [object] jinit_TechRTSFormInput_1($groupInterface) {
        $this.jinit_RTSFormInput_1($groupInterface)
        $this.initFields_TechRTSFormInput()
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.noMoneyGameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [RTSGameStrings]::getInstance_0().NO_MONEY, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2), $basicColorFactory.WHITE, [BooleanFactory]::getInstance_0().FALSE)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([RTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.noMoneyGameNotificationEvent.setBasicColorP_1($geographicMapInterface.getForegroundBasicColor_0())
    }
    [void] processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) {
        ([RTSFormInput]$this).process_1($layerManager)
        $commonStrings = [CommonStrings]::getInstance_0()
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $technologyRTSInterfaceImageItem = $item
        $rtsInterface = $technologyRTSInterfaceImageItem.getRtsInterface_0()
        $this.logUtil.putF_3($stringMaker.append_1('isUpgradeable: ').appendboolean_1($rtsInterface.isUpgradeable_0()).toString_0(), $this, $commonStrings.PROCESS)
        if ($rtsInterface.isUpgradeable_0()) {
            $cost = $rtsInterface.getUpgradeCost_0()
            $capital = $rtsPlayerLayerInterface.getCapital_0()
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $this.logUtil.putF_3($stringMaker.appendint_1($cost).append_1('<=').appendint_1($capital.getTotalMoney_0()).toString_0(), $this, $commonStrings.PROCESS)
            if (($cost -le $capital.getTotalMoney_0())) {
                $rtsPlayerLayerInterface.add_1([BuildingSound]::getInstance_0())
                $capital.removeMoney_1($cost)
                $rtsInterface.upgrade_0()
                $technologyRTSInterfaceImageItem.update_0()
                [TechEventHandler]::getInstance_0().fireEvent_1($this.EVENT)
            } else {
                $rtsPlayerLayerInterface.add_1([ErrorSound]::getInstance_0())
                if ((-not $rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.noMoneyGameNotificationEvent)
                }
            }
        }
    }
}


