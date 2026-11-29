# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class StartCanvas : RunnableCanvas {
    static [string] $jinterfaces = ' GameCanvasRunnableInterface MenuListener DisplayChangeEventListener '
    [object] $basicColorFactory = $null
    [object] $features = $null
    [object] $openGLFeatureFactory = $null
    [object] $myCommandsFactory = $null
    [object] $gameAdStateFactory = $null
    [object] $gameStateFactory = $null
    [object] $gameInputStrings = $null
    [object] $formUtil = $null
    [object] $basicGameDemoPaintable = $null
    [object] $specialAnimationInterface = $null
    [object] $paintedSpecialAnimationInterface = $null
    [object] $fullScreenUtil = $null
    [object] $highScoresHelper = $null
    [object] $realHighScoresPaintable = $null
    [object] $highScoresPaintable = $null
    [object] $state = 0
    [object] $timeDelayHelper = $null
    [object] $highScoresFactoryInterface = $null
    [object] $menuInputProcessor = $null
    [object] $menuForm = $null
    [object] $gameInitializationInterfaceFactoryInterface = $null
    [object] $initialized = $false
    [object] $defaultPaintableInterface = $null
    [object] $paintableInterface = $null
    [object] $overlayPaintable = $null
    [object] $tempWait = 0
    [object] $inputToGameKeyMapping = $null
    [object] $gameRunnable = $null
    [object] $progressPaintable = $null
    [object] $isSingleKeyRepeatableProcessing = $false
    [object] $NONE = $null
    [object] $gameKeyEventFactory = $null
    [object] $SET_STATE = $null
    [object] $baseGameStatistics = $null
    static [object] $id = 0
    static [object] $BOT_GAME_STATS = 'Bot Game Statistics: '

    [void] initFields_StartCanvas() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.features = [Features]::getInstance_0()
        $this.openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $this.myCommandsFactory = [MyCommandsFactory]::getInstance_0()
        $this.gameAdStateFactory = [GameAdStateFactory]::getInstance_0()
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.formUtil = [FormUtil]::getInstance_0()
        $this.basicGameDemoPaintable = [StatePaintableFactory]::getInstance_0()
        $this.specialAnimationInterface = [SpecialAnimation]::getInstance_0()
        $this.paintedSpecialAnimationInterface = [SpecialAnimation]::getInstance_0()
        $this.fullScreenUtil = [FullScreenUtil]::getInstance_0()
        $this.highScoresHelper = [HighScoresHelper]::new().jinit_HighScoresHelper_0()
        $this.realHighScoresPaintable = [HighScoresPaintable]::new().jinit_HighScoresPaintable_0()
        $this.highScoresPaintable = [NullPaintable]::getInstance_0()
        $this.state = 0
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(6000)
        $this.menuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.menuForm = [ScrollSelectionForm]::getNullScrollSelectionForm_0()
        $this.defaultPaintableInterface = [NullPaintable]::getInstance_0()
        $this.paintableInterface = [NullPaintable]::getInstance_0()
        $this.tempWait = [NullWaitGameRunnable]::getInstance_0().WAIT
        $this.inputToGameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        $this.gameRunnable = [NullWaitGameRunnable]::getInstance_0()
        $this.progressPaintable = [ProgressCanvasFactory]::getLazyInstance_0()
        $this.isSingleKeyRepeatableProcessing = $this.features.isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS)
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.SET_STATE = 'setState'
        $this.baseGameStatistics = [GameStatisticsFactory]::getInstance_0()
    }
    [object] jinit_StartCanvas_7($abeClientInformation, $commandListener_l, $highScoresFactoryInterface_l, $paintable, $overlayPaintable_l, $gameInitializationInterfaceFactoryInterface_l, $isContinue) {
        $this.jinit_RunnableCanvas_3($commandListener_l, [CurrentDisplayableFactory]::getInstance_0().DEFAULT_CHILD_NAME_LIST, $true)
        $this.initFields_StartCanvas()
        $this.setWait_1([NullWaitGameRunnable]::getInstance_0().WAIT)
        $this.gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface_l
        [GameInitializationUtil]::getInstance_0().initDemo_3($abeClientInformation, $this, $gameInitializationInterfaceFactoryInterface_l)
        [ResizableListenerHandler]::getInstance_0().fireEvent_1($false)
        $this.overlayPaintable = $overlayPaintable_l
        $this.highScoresFactoryInterface = $highScoresFactoryInterface_l
        $this.setDefaultPaintableInterface_1($paintable)
        $this.setPaintableInterface_1($this.getDefaultPaintableInterface_0())
        if ($isContinue) {
            $this.addCommand_1([GameCommandsFactory]::getInstance_0().CONTINUE_COMMAND)
        }
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1([GameFeatureFactory]::getInstance_0().SOUND)) {
            $this.mediaInit_0()
        }
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $scrollSelectionForm = $this.getMenuForm_0()
            if ((-not [JR]::isNull($scrollSelectionForm))) {
                $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
                $rectangle = $this.formUtil.createFormRectangle_0()
                $scrollSelectionForm.init_2($rectangle, $formType)
            }
            $this.overlayPaintable.init_0()
        } catch {
            $jcaughtN98590 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN98590, [Exception])) {
                $e = $jcaughtN98590
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN98590
            }
        }
    }
    [object] getCustomCommands_0() {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        if ([J2MEUtil]::isHTML_0()) {
            $commandArray = [object[]]@($gameCommandsFactory.START_COMMAND, [HighScoreCommands]::getInstance_0().DISPLAY, [GameInputMappingCanvas]::DISPLAY, $gameCommandsFactory.DISPLAY_ABOUT)
            return $commandArray
        } else {
            $commandList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $commandList.add_1($gameCommandsFactory.START_COMMAND)
            $inApplicationPurchaseFactory = [InApplicationPurchaseFactory]::getInstance_0()
            if ($inApplicationPurchaseFactory.isEnabled_0()) {
                $list = [LockableFeatureFactory]::getInstance_0().getList_0()
                if ((($list.size_0() -gt 0) -and (-not $inApplicationPurchaseFactory.isPurchased_1($list.get_1(0))))) {
                    $commandList.add_1($gameCommandsFactory.BUY_COMMAND)
                }
            }
            $commandList.add_1([HighScoreCommands]::getInstance_0().DISPLAY)
            try {
                $isOverScan = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0().isOverScan_0()
                if ([SWTUtil]::isSWT) {
                    $commandList.add_1([GameInputMappingCanvas]::DISPLAY)
                } elseif ((-not $isOverScan)) {
                    $commandList.add_1($gameCommandsFactory.DISPLAY_OPTIONS)
                    $commandList.add_1($gameCommandsFactory.DISPLAY_LOAD_FORM)
                    $commandList.add_1([GameInputMappingCanvas]::DISPLAY)
                }
            } catch {
                $jcaughtN99471 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN99471, [Exception])) {
                    $e = $jcaughtN99471
                } else {
                    throw $jcaughtN99471
                }
            }
            $commandList.add_1($gameCommandsFactory.DISPLAY_ABOUT)
            $commandArray = $commandList.toArray_0()
            return $commandArray
        }
        return $null
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $commandArray = $this.getCustomCommands_0()
        $size = $commandArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.addCommand_1($commandArray[$index])
        }
        [CustomGameMenuUtil]::add_1($this)
        $this.setCommandListener_1($cmdListener)
    }
    [void] initPostPaint_0() {
    }
    [void] mediaInit_0() {
        [AllBinaryMediaManager]::init_1([EarlySoundsFactory]::getInstance_0())
    }
    [void] itemStateChanged_1($item) {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
    [void] initMenu_0() {
        $this.close_0()
        $this.open_0()
    }
    [void] open_0() {
        [BasicMotionGesturesHandler]::getInstance_0().addListenerInterface_1($this.getMenuInputProcessor_0())
        [GameKeyEventHandler]::getInstance_0().addListener_1($this.getMenuInputProcessor_0())
    }
    [void] close_0() {
        [BasicMotionGesturesHandler]::getInstance_0().removeListener_1($this.getMenuInputProcessor_0())
        [GameKeyEventHandler]::getInstance_0().removeListener_1($this.getMenuInputProcessor_0())
    }
    [object] getSourceId_0() {
        return [StartCanvas]::id
        return $null
    }
    [void] keyPressed_1($keyCode) {
        $this.keyPressedByDevice_2($keyCode, 0)
    }
    [void] keyReleased_1($keyCode) {
        $this.keyReleasedByDevice_2($keyCode, 0)
    }
    [void] keyRepeated_1($keyCode) {
        $this.keyRepeatedByDevice_2($keyCode, 0)
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
        $this.addGameKeyEvent_2($keyCode, $false)
    }
    [void] keyReleasedByDevice_2($keyCode, $deviceId) {
        $this.removeGameKeyEvent_2($keyCode, $false)
    }
    [void] keyRepeatedByDevice_2($keyCode, $deviceId) {
        if ($this.isSingleKeyRepeatableProcessing) {
            $this.addGameKeyEvent_2($keyCode, $true)
        }
    }
    [void] addGameKeyEvent_2($keyCode, $repeated) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.NONE))) {
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this, $gameKey)
                [DownGameKeyEventHandler]::getInstance_0().fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.ADD_KEY_EVENT)
            }
        } catch {
            $jcaughtN101783 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN101783, [Exception])) {
                $e = $jcaughtN101783
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN101783
            }
        }
    }
    [void] removeGameKeyEvent_2($keyCode, $repeated) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.NONE))) {
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this, $gameKey)
                [UpGameKeyEventHandler]::getInstance_0().fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.REMOVE_KEY_EVENT)
            }
        } catch {
            $jcaughtN102269 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN102269, [Exception])) {
                $e = $jcaughtN102269
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.REMOVE_KEY_EVENT, $e)
            } else {
                throw $jcaughtN102269
            }
        }
    }
    [void] pause_0() {
        $this.close_0()
        $this.setPaused_1($true)
    }
    [void] unPause_0() {
        $this.open_0()
        $this.setPaused_1($false)
    }
    [object] isPausable_0() {
        if (([JR]::eq([CurrentDisplayableFactory]::getInstance_0().getUsedRunnable_0(), [NullWaitGameRunnable]::getInstance_0()))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isGameOver_0() {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.NOT_IMPLEMENTED).append_1(' since not a game').toString_0(), $this, 'isGameOver')
        return $false
        return $null
    }
    [void] setLoadStateHashtable_1($hashtable) {
        $this.logUtil.putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', $this, 'setLoadStateHashtable')
    }
    [object] getLoadStateHashtable_0() {
        $this.logUtil.putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', $this, 'getLoadStateHashtable')
        return $this.stdUtil.NULL_TABLE
        return $null
    }
    [object] getCurrentStateHashtable_0() {
        $this.logUtil.putF_3('Trying to save the AI lol', $this, 'getCurrentStateHashtable')
        return $this.stdUtil.NULL_TABLE
        return $null
    }
    [void] setHighScoreSubmitted_1($isNotUsed) {
    }
    [void] paint_1($graphics) {
        $this.paintableInterface.paint_1($graphics)
        $this.paintedSpecialAnimationInterface.paintXY_3($graphics, 0, 0)
        $this.highScoresPaintable.paint_1($graphics)
        $this.getBasicGameDemoPaintable_0().paint_1($graphics)
        $this.overlayPaintable.paint_1($graphics)
        $this.progressPaintable.paint_1($graphics)
    }
    [void] paintThreed_1($graphics) {
        $this.paintableInterface.paintThreed_1($graphics)
        $this.paintedSpecialAnimationInterface.paintThreedXYZ_4($graphics, 0, 0, 0)
    }
    [void] processGameOver_0() {
        $this.logUtil.putF_3('Not Implemented since not a game', $this, 'setGameOver')
    }
    [void] demoStateChange_0() {
        $newState = [JR]::i32($this.state + 1)
        if (($newState -gt 2)) {
            $newState = 0
        } elseif (($newState -eq 2)) {
            if ((-not $this.highScoresHelper.isAnyHighScores_0())) {
                $newState = 0
            } else {
                $highScores = $this.highScoresHelper.getNextHighScores_0()
                if (([JR]::eq($highScores, [NullHighScoresSingletonFactory]::getInstance_0()))) {
                    $newState = 0
                } else {
                    $this.getRealHighScoresPaintable_0().setHighScores_1($highScores)
                }
            }
        }
        $this.setState_1($newState)
        $this.updateDemoState_0()
    }
    [void] updateDemoState_0() {
        [PreLogUtil]::put_3([SmallIntegerSingletonFactory]::getInstance_0().createInstance_1($this.state).toString_0(), $this, $this.SET_STATE)
        $this.getBasicGameDemoPaintable_0().setState_1($this.state)
        if (($this.state -eq 0)) {
            $this.highScoresPaintable = [NullPaintable]::getInstance_0()
            $this.paintedSpecialAnimationInterface = $this.getSpecialAnimationInterface_0()
            $this.getSpecialAnimationInterface_0().reset_0()
        } elseif (($this.state -eq 1)) {
            $this.paintedSpecialAnimationInterface = [SpecialAnimation]::getInstance_0()
        } elseif (($this.state -eq 2)) {
            $this.highScoresPaintable = $this.getRealHighScoresPaintable_0()
        }
        $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
        $gameAdState.processPageAdState_0()
    }
    [object] getNextRandom_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] createGameLayerManager_1($randomValue) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] createRunnable_1($randomLevel) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [void] createCanvas_0() {
        $this.highScoresPaintable = [NullPaintable]::getInstance_0()
        $randomLevel = $this.getNextRandom_0()
    }
    [void] start_0() {
    }
    [void] preDemoProcess_0() {
        $this.overlayPaintable.update_0()
    }
    [void] process_0() {
        $this.getMenuInputProcessor_0().processInputList_0()
        $this.preDemoProcess_0()
        if (($this.state -eq 0)) {
            $indexedAnimationBehavior = $this.getSpecialAnimationInterface_0().getAnimationBehavior_0()
            if (($indexedAnimationBehavior.loopIndex -lt 1)) {
                $this.timeDelayHelper.setStartTimeTNT_0()
            }
            $demoGameMidlet = $this.getCustomCommandListener_0()
        }
    }
    [void] startDemoGame_0() {
    }
    [void] processGame_0() {
        $this.gameRunnable.run_0()
        $this.specialAnimationInterface.nextFrame_0()
        $this.process_0()
    }
    [void] run_0() {
        $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
        try {
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2(50, 'Demo Thread')
            $this.setCurrentThread_0()
            $this.setRunning_1($true)
            if ($this.features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)) {
                $progressCanvas.end_0()
            } else {
                $progressCanvas.addNormalPortion_2(50, 'Demo Thread Running')
            }
            $this.fullScreenUtil.initOnRun_2($this, $this.getCustomCommandListener_0())
            $this.initMenu_0()
            $this.initPostPaint_0()
            $this.updateDemoState_0()
            if ($this.features.isDefault_1($this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                [OpenGLThreadUtil]::getInstance_0().onResume_0()
            }
            if (($this.features.isDefault_1($this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) -or [J2MEUtil]::isHTML_0())) {
            } else {
                while ($this.isRunning_0()) {
                    $this.loopTimeHelper.setStartTimeTNT_0()
                    $this.processGame_0()
                    $this.processLoopSleep_0()
                }
                $this.end_0()
            }
        } catch {
            $jcaughtN106002 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN106002, [Exception])) {
                $e = $jcaughtN106002
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN106002
            }
        }
        $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
    }
    [void] setRunning_1($running_l) {
        ([RunnableCanvas]$this).setRunning_1($running_l)
        try {
            if (((($this.features.isDefault_1($this.openGLFeatureFactory.OPENGL) -or [J2MEUtil]::isHTML_0())) -and (-not $running_l))) {
                $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
                $currentDisplayableFactory.clearRunnable_0()
                $this.end_0()
            }
        } catch {
            $jcaughtN106828 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN106828, [Exception])) {
                $e = $jcaughtN106828
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.SET_RUNNING, $e)
            } else {
                throw $jcaughtN106828
            }
        }
    }
    [void] end_0() {
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $this.baseGameStatistics.add_1([StringMaker]::new().jinit_StringMaker_0().append_1([StartCanvas]::BOT_GAME_STATS).append_1($this.baseGameStatistics.toString_0()).append_1([CommonSeps]::getInstance_0().NEW_LINE).toString_0())
        $this.baseGameStatistics.init_0()
        if ($this.features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)) {
            $progressCanvas.start_0()
        }
        $this.logUtil.putF_3('Demo End', $this, $this.commonStrings.RUN)
        $this.close_0()
        [DisplayChangeEventHandler]::getInstance_0().removeListener_1($this)
    }
    [void] setGameState_1($gameState) {
    }
    [object] getGameState_0() {
        return $this.gameStateFactory.PLAYING_GAME_STATE
        return $null
    }
    [object] getState_0() {
        return $this.state
        return $null
    }
    [void] setState_1($state_l) {
        $this.state = $state_l
    }
    [object] isHighScoreSubmitted_0() {
        $this.logUtil.putF_3('Wow the AI got a high score!', $this, 'isHighScoreSubmitted')
        return $false
        return $null
    }
    [object] getRealHighScoresPaintable_0() {
        return $this.realHighScoresPaintable
        return $null
    }
    [void] setSpecialAnimationInterface_1($specialAnimationInterface_l) {
        $specialAnimationInterface_l.setFrame_1(0)
        $this.specialAnimationInterface = $specialAnimationInterface_l
    }
    [object] getSpecialAnimationInterface_0() {
        return $this.specialAnimationInterface
        return $null
    }
    [void] setPaintableInterface_1($paintableInterface_l) {
        $this.paintableInterface = $paintableInterface_l
    }
    [object] getPaintableInterface_0() {
        return $this.paintableInterface
        return $null
    }
    [void] setDefaultPaintableInterface_1($defaultPaintableInterface_l) {
        $this.defaultPaintableInterface = $defaultPaintableInterface_l
    }
    [object] getDefaultPaintableInterface_0() {
        return $this.defaultPaintableInterface
        return $null
    }
    [object] getHighScoresFactoryInterface_0() {
        return $this.highScoresFactoryInterface
        return $null
    }
    [void] setMenuInputProcessor_1($menuInputProcessor_l) {
        $this.menuInputProcessor = $menuInputProcessor_l
    }
    [object] getMenuInputProcessor_0() {
        return $this.menuInputProcessor
        return $null
    }
    [object] getMenuForm_0() {
        return $this.menuForm
        return $null
    }
    [void] setMenuForm_1($menuForm_l) {
        $this.menuForm = $menuForm_l
    }
    [object] isInitialized_0() {
        return $this.initialized
        return $null
    }
    [object] getOverlayPaintable_0() {
        return $this.overlayPaintable
        return $null
    }
    [void] setBasicGameDemoPaintable_1($basicGameDemoPaintable_l) {
        $this.basicGameDemoPaintable = $basicGameDemoPaintable_l
    }
    [object] getBasicGameDemoPaintable_0() {
        return $this.basicGameDemoPaintable
        return $null
    }
    [void] setTempWait_1($tempWait_l) {
        $this.tempWait = $tempWait_l
    }
    [object] getTempWait_0() {
        return $this.tempWait
        return $null
    }
    [object] isSingleThread_0() {
        return ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0() -or [SWTUtil]::isSWT)
        return $null
    }
    [object] isRunningInAnotherThread_0() {
        $features_l = [Features]::getInstance_0()
        $openGLFeatureFactory_l = [OpenGLFeatureFactory]::getInstance_0()
        if ($features_l.isDefault_1($openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD)) {
            return $true
        } else {
            return $this.isRunning_0()
        }
        return $null
    }
    [object] getGameInitializationInterfaceFactoryInterface_0() {
        return $this.gameInitializationInterfaceFactoryInterface
        return $null
    }
    [object] getTitle_0() {
        return ([RunnableCanvas]$this).getTitle_0()
        return $null
    }
    [object] isPaused_0() {
        return ([RunnableCanvas]$this).isPaused_0()
        return $null
    }
    [object] getType_0() {
        return ([RunnableCanvas]$this).getType_0()
        return $null
    }
}


