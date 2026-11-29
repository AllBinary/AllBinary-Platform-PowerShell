# Generated Code Do Not Modify
# package org.allbinary.game.input

class MapSelectionGameInputProcessor : Processor {
    static [string] $jinterfaces = ' GameInputProcessorInterface PlayerGameInputCompositeInterface '
    [object] $logUtil = $null
    [object] $gameCanvas = $null
    [object] $raceTrackGeographicMapInterfaceFactoryInterface = $null
    [object] $preGameSelectorPaintable = $null
    [object] $inputTimeHelper = $null
    [object] $playerGameInput = $null
    [object] $lockedIndex = 0
    [object] $abRunnable = $null

    [void] initFields_MapSelectionGameInputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.inputTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(650)
        $this.abRunnable = [MapSelectionGameInputProcessor_MapSelectionRunnable]::new().jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1($this)
    }
    [object] jinit_MapSelectionGameInputProcessor_4($gameCanvas_l, $raceTrackGeographicMapInterfaceFactoryInterface_l, $mapSelectorPaintable, $lockedIndex_l) {
        $this.jinit_Processor_0()
        $this.initFields_MapSelectionGameInputProcessor()
        $this.gameCanvas = $gameCanvas_l
        $this.raceTrackGeographicMapInterfaceFactoryInterface = $raceTrackGeographicMapInterfaceFactoryInterface_l
        $this.preGameSelectorPaintable = $mapSelectorPaintable
        $this.playerGameInput = [GameInputProcessorComposite]::new().jinit_GameInputProcessorComposite_2('Map Selection', $this)
        $this.lockedIndex = $lockedIndex_l
        return $this
    }
    [void] process_0() {
        $this.getPlayerGameInput_0().update_0()
    }
    [void] onInput_1($list) {
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list.get_1($index)
            $key = [GameKeyEventUtil]::getKey_1($anyType)
            if ((((([JR]::eq($key, [Canvas]::LEFT)) -or ([JR]::eq($key, [Canvas]::RIGHT))) -or ([JR]::eq($key, [Canvas]::UP))) -or ([JR]::eq($key, [Canvas]::DOWN)))) {
                if ($this.inputTimeHelper.isTimeTNT_0()) {
                    [SecondaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
                    $this.preGameSelectorPaintable.getPreGameSelectionForm_0().processInputKey_1($key)
                    break
                }
            } elseif (($key -eq [Canvas]::KEY_NUM0)) {
                $selectedIndex = $this.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0()
                if ((($selectedIndex -lt $this.lockedIndex) -or (-not [LockedUtil]::getInstance_0().isLocked_0()))) {
                    if ((-not $this.abRunnable.isRunning_0())) {
                        $this.abRunnable.setRunning_1($true)
                        [ThreadObjectUtil]::getInstance_0().processThread_1($this.abRunnable)
                    }
                    break
                } else {
                    [LockedFeatureNotificationUtil]::getInstance_0().fire_0()
                }
            }
            $list.clear_0()
        }
    }
    [void] processInput_1($layerManager) {
    }
    [void] initInputProcessors_0() {
    }
    [object] getName_0() {
        return $this.toString_0()
        return $null
    }
    [object] getPlayerGameInput_0() {
        return $this.playerGameInput
        return $null
    }
}

class MapSelectionGameInputProcessor_MapSelectionRunnable : ABRunnable {
    [object] $inputProcessor = $null

    [void] initFields_MapSelectionGameInputProcessor_MapSelectionRunnable() {
    }
        [object] jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1($inputProcessor_l) {
            $this.jinit_ABRunnable_0()
            $this.initFields_MapSelectionGameInputProcessor_MapSelectionRunnable()
            $this.inputProcessor = $inputProcessor_l
            return $this
        }
        [void] run_0() {
            try {
                $this.setRunning_1($true)
                [SecondaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
                $track = [JR]::i32($this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0() + 1)
                $wave = $this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack_1($track)
                $this.inputProcessor.gameCanvas.getLayerManager_0().getGameInfo_0().setCurrentLevel_1($wave)
                $this.inputProcessor.gameCanvas.buildGameInit_1($false)
                [GameKeyEventHandler]::getInstance_0().removeListener_1($this.inputProcessor.getPlayerGameInput_0())
                $this.setRunning_1($false)
            } catch {
                $jcaughtN84902 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN84902, [Exception])) {
                    $e = $jcaughtN84902
                $this.setRunning_1($false)
                $logUtil = [LogUtil]::getInstance_0()
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN84902
                }
            }
        }
}


