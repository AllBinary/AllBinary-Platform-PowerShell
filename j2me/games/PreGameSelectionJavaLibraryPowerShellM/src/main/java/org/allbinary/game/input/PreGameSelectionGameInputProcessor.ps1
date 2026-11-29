# Generated Code Do Not Modify
# package org.allbinary.game.input

class PreGameSelectionGameInputProcessor : Processor {
    static [string] $jinterfaces = ' GameInputProcessorInterface PlayerGameInputCompositeInterface '
    [object] $logUtil = $null
    [object] $gameCanvas = $null
    [object] $preGameSelectorPaintable = $null
    [object] $inputTimeHelper = $null
    [object] $nextGameState = $null
    [object] $playerGameInput = $null
    [object] $lockedIndex = 0
    [object] $abRunnable = $null

    [void] initFields_PreGameSelectionGameInputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.inputTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(650)
        $this.abRunnable = [PreGameSelectionGameInputProcessor_PreGameSelectionRunnable]::new().jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1($this)
    }
    [object] jinit_PreGameSelectionGameInputProcessor_4($gameCanvas_l, $preGameSelectorPaintable_l, $nextGameState_l, $lockedIndex_l) {
        $this.jinit_Processor_0()
        $this.initFields_PreGameSelectionGameInputProcessor()
        $this.gameCanvas = $gameCanvas_l
        $this.preGameSelectorPaintable = $preGameSelectorPaintable_l
        $this.nextGameState = $nextGameState_l
        $this.playerGameInput = [GameInputProcessorComposite]::new().jinit_GameInputProcessorComposite_2('Pre Game Selection', $this)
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
                    $this.getPreGameSelectorPaintable_0().getPreGameSelectionForm_0().processInputKey_1($key)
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
        }
        $list.clear_0()
    }
    [object] getPreGameSelectorPaintable_0() {
        return $this.preGameSelectorPaintable
        return $null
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

class PreGameSelectionGameInputProcessor_PreGameSelectionRunnable : ABRunnable {
    [object] $inputProcessor = $null

    [void] initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable() {
    }
        [object] jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1($inputProcessor_l) {
            $this.jinit_ABRunnable_0()
            $this.initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable()
            $this.inputProcessor = $inputProcessor_l
            return $this
        }
        [void] run_0() {
            try {
                $this.setRunning_1($true)
                [SecondaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
                $this.inputProcessor.gameCanvas.setGameState_1($this.inputProcessor.nextGameState)
                [GameKeyEventHandler]::getInstance_0().removeListener_1($this.inputProcessor.getPlayerGameInput_0())
                $this.setRunning_1($false)
            } catch {
                $jcaughtN84313 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN84313, [Exception])) {
                    $e = $jcaughtN84313
                $this.setRunning_1($false)
                $logUtil = [LogUtil]::getInstance_0()
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN84313
                }
            }
        }
}


