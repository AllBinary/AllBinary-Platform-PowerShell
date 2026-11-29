# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoCanvas : RunnableCanvas {
    static [string] $jinterfaces = ' GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface '
    [object] $basicColorFactory = $null
    [object] $myCommandsFactory = $null
    [object] $gameAdStateFactory = $null
    [object] $gameInputStrings = $null
    [object] $gameStateFactory = $null
    [object] $threadFactoryUtil = $null
    [object] $formUtil = $null
    [object] $fullscreenPaintable = $null
    [object] $basicGameDemoPaintable = $null
    [object] $specialAnimationInterface = $null
    [object] $paintedSpecialAnimationInterface = $null
    [object] $fullScreenUtil = $null
    [object] $gameCanvas = $null
    [object] $highScoresHelper = $null
    [object] $realHighScoresPaintable = $null
    [object] $highScoresPaintable = $null
    [object] $state = 0
    [object] $canvasThread = $null
    [object] $timeDelayHelper = $null
    [object] $basicColor = $null
    [object] $abeClientInformation = $null
    [object] $highScoresFactoryInterface = $null
    [object] $menuInputProcessor = $null
    [object] $menuForm = $null
    [object] $gameInitializationInterfaceFactoryInterface = $null
    [object] $initialized = $false
    [object] $demoGameRunnable = $null
    [object] $defaultPaintableInterface = $null
    [object] $paintableInterface = $null
    [object] $overlayPaintable = $null
    [object] $progressPaintable = $null
    [object] $tempWait = 0
    [object] $inputToGameKeyMapping = $null
    [object] $gameRunnable = $null
    [object] $isSingleKeyRepeatableProcessing = $false
    [object] $NONE = $null
    [object] $gameKeyEventFactory = $null
    [object] $lastKeyNotMapped = 0
    [object] $SET_STATE = $null
    [object] $baseGameStatistics = $null
    static [object] $id = 0
    static [object] $BOT_GAME_STATS = 'Bot Game Statistics: '
    static [object] $TYPE = 3

    [void] initFields_DemoCanvas() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.myCommandsFactory = [MyCommandsFactory]::getInstance_0()
        $this.gameAdStateFactory = [GameAdStateFactory]::getInstance_0()
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.threadFactoryUtil = [ThreadFactoryUtil]::getInstance_0()
        $this.formUtil = [FormUtil]::getInstance_0()
        $this.fullscreenPaintable = [FullScreenPaintableFactory]::getInstance_0().paintable
        $this.basicGameDemoPaintable = [StatePaintableFactory]::getInstance_0()
        $this.specialAnimationInterface = [SpecialAnimation]::getInstance_0()
        $this.paintedSpecialAnimationInterface = [SpecialAnimation]::getInstance_0()
        $this.fullScreenUtil = [FullScreenUtil]::getInstance_0()
        $this.gameCanvas = [NullGameCanvas]::getInstance_0()
        $this.highScoresHelper = [HighScoresHelper]::new().jinit_HighScoresHelper_0()
        $this.realHighScoresPaintable = [HighScoresPaintable]::new().jinit_HighScoresPaintable_0()
        $this.highScoresPaintable = [NullPaintable]::getInstance_0()
        $this.state = 0
        $this.canvasThread = [NullThread]::NULL_THREAD
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(6000)
        $this.basicColor = $this.basicColorFactory.RED
        $this.menuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.menuForm = [ScrollSelectionForm]::getNullScrollSelectionForm_0()
        $this.defaultPaintableInterface = [NullPaintable]::getInstance_0()
        $this.paintableInterface = [NullPaintable]::getInstance_0()
        $this.progressPaintable = [ProgressCanvasFactory]::getLazyInstance_0()
        $this.tempWait = [NullWaitGameRunnable]::getInstance_0().WAIT
        $this.inputToGameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        $this.gameRunnable = [NullWaitGameRunnable]::getInstance_0()
        $this.isSingleKeyRepeatableProcessing = [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS)
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.lastKeyNotMapped = [JR]::i32(-1)
        $this.SET_STATE = 'setState'
        $this.baseGameStatistics = [GameStatisticsFactory]::getInstance_0()
    }
    [object] jinit_DemoCanvas_7($abeClientInformation_l, $commandListener_l, $highScoresFactoryInterface_l, $paintable, $overlayPaintable_l, $gameInitializationInterfaceFactoryInterface_l, $isContinue) {
        $this.jinit_RunnableCanvas_3($commandListener_l, [CurrentDisplayableFactory]::getInstance_0().DEFAULT_CHILD_NAME_LIST, $true)
        $this.initFields_DemoCanvas()
        $this.abeClientInformation = $abeClientInformation_l
        $this.setWait_1([NullWaitGameRunnable]::getInstance_0().WAIT)
        $this.gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface_l
        [GameInitializationUtil]::getInstance_0().initDemo_3($abeClientInformation_l, $this, $gameInitializationInterfaceFactoryInterface_l)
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
        $this.demoGameRunnable = [DemoGameStartupRunnable]::new().jinit_DemoGameStartupRunnable_1($this)
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonLabels.START_LABEL).append_1($this.displayInfo.toString_0()).toString_0(), $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
            $scrollSelectionForm = $this.getMenuForm_0()
            if ((-not [JR]::isNull($scrollSelectionForm))) {
                $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
                $rectangle = $this.formUtil.createFormRectangle_0()
                $scrollSelectionForm.init_2($rectangle, $formType)
            }
            $this.overlayPaintable.init_0()
        } catch {
            $jcaughtN104488 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN104488, [Exception])) {
                $e = $jcaughtN104488
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN104488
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
                $jcaughtN105518 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN105518, [Exception])) {
                    $e = $jcaughtN105518
                } else {
                    throw $jcaughtN105518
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
        $commandTextItemArrayFactory = [DemoLimitedCommandTextItemArrayFactory]::getInstance_0().getCommandTextItemArrayFactory_0()
        $items = $commandTextItemArrayFactory.getInstance_3($this.getCommandStack_0(), $this.basicColorFactory.BLACK, $this.basicColorFactory.WHITE)
        $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
        $rectangle = $this.formUtil.createFormRectangle_0()
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonLabels.START_LABEL).append_1($this.displayInfo.toString_0()).toString_0(), $this, 'initMenu')
        $scrollSelectionForm = [CommandCurrentSelectionFormFactory]::getInstance_8([StringUtil]::getInstance_0().EMPTY_STRING, $items, $rectangle, $formType, 15, $true, $this.basicColorFactory.BLACK, $this.basicColorFactory.WHITE)
        $this.setMenuForm_1($scrollSelectionForm)
        $formType2 = [FormTypeFactory]::getInstance_0().getFormType_0()
        $rectangle2 = $this.formUtil.createFormRectangle_0()
        $scrollSelectionForm.init_2($rectangle2, $formType2)
        if ((-not [JR]::eq($this.getMenuForm_0(), [ScrollSelectionFormNoneFactory]::getInstance_0()))) {
            $this.setMenuInputProcessor_1([CommandFormInputProcessor]::new().jinit_CommandFormInputProcessor_4([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1), $this, $this.getMenuForm_0()))
        }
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
        return [DemoCanvas]::id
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
                if (($this.lastKeyNotMapped -ne $keyCode)) {
                    $this.lastKeyNotMapped = $keyCode
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.ADD_KEY_EVENT)
                }
            }
        } catch {
            $jcaughtN108690 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN108690, [Exception])) {
                $e = $jcaughtN108690
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN108690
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
            $jcaughtN109239 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN109239, [Exception])) {
                $e = $jcaughtN109239
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.REMOVE_KEY_EVENT, $e)
            } else {
                throw $jcaughtN109239
            }
        }
    }
    [void] pause_0() {
        $this.close_0()
        $this.setPaused_1($true)
        $this.gameRunnable = [NullWaitGameRunnable]::getInstance_0()
        $this.gameCanvas.pause_0()
    }
    [void] unPause_0() {
        $this.open_0()
        $this.gameCanvas.unPause_0()
        $this.gameRunnable = $this.gameCanvas.gameRunnable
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
        $this.fullscreenPaintable.paint_1($graphics)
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
            if (((-not $this.demoGameRunnable.isRunning_0()) -and $this.gameCanvas.isInitialized_0())) {
                $this.getSpecialAnimationInterface_0().reset_0()
            }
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
    [void] create_0() {
        [PreLogUtil]::put_3($this.commonStrings.START, $this, 'create')
        $this.highScoresPaintable = [NullPaintable]::getInstance_0()
        $randomLevel = $this.getNextRandom_0()
        $this.gameCanvas = $this.createRunnable_1($randomLevel)
        $this.basicColor = $this.gameCanvas.getLayerManager_0().getForegroundBasicColor_0()
        $this.getRealHighScoresPaintable_0().setBasicColorP_1($this.basicColor)
        $this.gameCanvas.setGameCanvasStartListener_1($this)
        $gameInfo = $this.gameCanvas.getLayerManager_0().getGameInfo_0()
        $this.getHighScoresFactoryInterface_0().fetchHighScores_2($gameInfo, $this.highScoresHelper)
    }
    [void] start_0() {
        $gameCanvas_l = $this.gameCanvas
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Game Thread in DemoCanvas: ').append_1($this.stringUtil.toString_1($gameCanvas_l)).toString_0(), $this, $this.commonStrings.START)
        $this.canvasThread = $this.threadFactoryUtil.getInstanceGameCanvasRunnable_1($gameCanvas_l)
        $this.gameCanvas.setThread_1($this.canvasThread)
        $this.threadFactoryUtil.start_1($this.canvasThread)
        if (($this.getWait_0() -eq [NullWaitGameRunnable]::getInstance_0().WAIT)) {
            $this.setWait_1($this.getTempWait_0())
        }
    }
    [void] preDemoProcess_0() {
        if (((-not $this.gameCanvas.isInitialized_0()) -or ([JR]::eq($this.gameCanvas.getTitle_0(), [NullGameCanvas]::NO_GAME)))) {
            if ([AllBinaryMediaManager]::update_0()) {
                if ((-not [PrimaryPlayerQueueFactory]::getInstance_0().process_0())) {
                    [SecondaryPlayerQueueFactory]::getInstance_0().process_0()
                }
            }
        }
        $this.overlayPaintable.update_0()
    }
    [void] process_0() {
        ([RunnableCanvas]$this).process_0()
        $this.getMenuInputProcessor_0().processInputList_0()
        $this.preDemoProcess_0()
        if (($this.state -eq 0)) {
            $indexedAnimationBehavior = ($this.getSpecialAnimationInterface_0().getAnimationBehavior_0())
            if (($indexedAnimationBehavior.loopIndex -lt 1)) {
                $this.timeDelayHelper.setStartTimeTNT_0()
            }
            $demoGameMidlet = $this.getCustomCommandListener_0()
            if (((-not [JR]::eq($this.gameCanvas, [NullGameCanvas]::getInstance_0())) -and $this.gameCanvas.isGameOver_0())) {
                $this.stopGameDemo_0()
                $randomLevel = $this.getNextRandom_0()
                $gameInfo = $this.gameCanvas.getLayerManager_0().getGameInfo_0()
                $gameInfo.setCurrentLevel_1($randomLevel)
                $this.gameCanvas.setGameOver_1($false)
                $this.start_0()
            } elseif ((([JR]::eq($this.gameCanvas, [NullGameCanvas]::getInstance_0())) -and $demoGameMidlet.isReady_0())) {
                if ((-not $this.demoGameRunnable.isRunning_0())) {
                    $this.startDemoGame_0()
                    $this.demoGameRunnable.setRunning_1($true)
                    $thread_l = $this.threadFactoryUtil.getInstanceForRunnable_1($this.demoGameRunnable)
                    $this.demoGameRunnable.setThread_1($thread_l)
                    $this.threadFactoryUtil.start_1($thread_l)
                }
            }
        }
    }
    [void] startDemoGame_0() {
        [DemoCanvasProgressUtil]::showProgress_1($this)
    }
    [void] stopGameDemo_0() {
        if ((-not [JR]::eq($this.gameCanvas, [NullGameCanvas]::getInstance_0()))) {
            $this.logUtil.putF_3('Set Running False', $this, 'stopGameDemo')
            $this.gameCanvas.setRunning_1($false)
        }
        [ThreadUtil]::getInstance_0().join_1($this.canvasThread)
    }
    [void] showGamePaintable_0() {
        $METHOD_NAME = 'showGamePaintable'
        [PreLogUtil]::put_3($this.commonStrings.START, $this, $METHOD_NAME)
        $isDefault = [J2MEUtil]::isHTML_0()
        if ((((-not [JR]::eq($this.gameCanvas, [NullGameCanvas]::getInstance_0())) -and ((($this.gameCanvas.isRunning_0() -or $isDefault) -or [SWTUtil]::isSWT))) -and (-not (([JR]::eq($this.gameCanvas.getType_0(), [NullGameCanvas]::TYPE)))))) {
            $this.gameRunnable = $this.gameCanvas.gameRunnable
            [PreLogUtil]::put_3('Showing Game', $this, $METHOD_NAME)
            $this.setPaintableInterface_1($this.gameCanvas)
        } else {
            $this.gameRunnable = [NullWaitGameRunnable]::getInstance_0()
            [PreLogUtil]::put_3('Not Showing Game', $this, $METHOD_NAME)
            $this.setPaintableInterface_1($this.getDefaultPaintableInterface_0())
        }
    }
    [object] isReadyForStateChange_0() {
        return ((-not $this.demoGameRunnable.isRunning_0()) -and $this.gameCanvas.isInitialized_0())
        return $null
    }
    [void] processGame_0() {
        $this.gameRunnable.run_0()
        if (((-not $this.specialAnimationInterface.isComplete_0()) -and $this.isReadyForStateChange_0())) {
            $this.specialAnimationInterface.nextFrame_0()
        }
        if (($this.timeDelayHelper.isTimeTNT_0() -and $this.isReadyForStateChange_0())) {
            $this.demoStateChange_0()
        } else {
            $this.process_0()
        }
    }
    [void] run_0() {
        $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
        try {
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $features = [Features]::getInstance_0()
            $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2(50, 'Demo Thread')
            $this.setCurrentThread_0()
            $this.setRunning_1($true)
            if ($features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)) {
                $progressCanvas.end_0()
            } else {
                $progressCanvas.addNormalPortion_2(50, 'Demo Thread Running')
            }
            $this.fullScreenUtil.initOnRun_2($this, $this.getCustomCommandListener_0())
            $this.initMenu_0()
            $this.initPostPaint_0()
            $this.updateDemoState_0()
            if ($features.isDefault_1($openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                while ((([JR]::eq($this.gameCanvas, [NullGameCanvas]::getInstance_0())) -or (-not $this.gameCanvas.isInitialized_0()))) {
                    $this.loopTimeHelper.setStartTimeTNT_0()
                    $this.processGame_0()
                    $this.processLoopSleep_0()
                }
                $demoGameRunnable_l = [DemoGameRunnable]::new().jinit_DemoGameRunnable_1($this)
                $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
                $currentDisplayableFactory.setRunnable_1($demoGameRunnable_l)
                $currentDisplayableFactory.setMyCanvas_1($this)
                [OpenGLThreadUtil]::getInstance_0().onResume_0()
            }
            if (($features.isDefault_1($openGLFeatureFactory.OPENGL_AS_GAME_THREAD) -or [J2MEUtil]::isHTML_0())) {
                $demoGameRunnable_l = [DemoGameRunnable]::new().jinit_DemoGameRunnable_1($this)
                $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
                $currentDisplayableFactory.setRunnable_1($demoGameRunnable_l)
                $currentDisplayableFactory.setMyCanvas_1($this)
            } else {
                while ($this.isRunning_0()) {
                    $this.run3_0()
                }
                $this.end_0()
            }
        } catch {
            $jcaughtN115614 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN115614, [Exception])) {
                $e = $jcaughtN115614
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN115614
            }
        }
        $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
    }
    [void] run3_0() {
        $this.loopTimeHelper.setStartTimeTNT_0()
        $this.processGame_0()
        $this.processLoopSleep_0()
    }
    [void] setRunning_1($running_l) {
        ([RunnableCanvas]$this).setRunning_1($running_l)
        try {
            $features = [Features]::getInstance_0()
            $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
            if ($running_l) {
            } else {
                if (((($features.isDefault_1($openGLFeatureFactory.OPENGL) -or [J2MEUtil]::isHTML_0())) -or [SWTUtil]::isSWT)) {
                    $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
                    $currentDisplayableFactory.clearRunnable_0()
                    $this.end_0()
                }
            }
        } catch {
            $jcaughtN117039 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN117039, [Exception])) {
                $e = $jcaughtN117039
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.SET_RUNNING, $e)
            } else {
                throw $jcaughtN117039
            }
        }
    }
    [void] end_0() {
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $features = [Features]::getInstance_0()
        $this.baseGameStatistics.add_1([StringMaker]::new().jinit_StringMaker_0().append_1([DemoCanvas]::BOT_GAME_STATS).append_1($this.baseGameStatistics.toString_0()).append_1([CommonSeps]::getInstance_0().NEW_LINE).toString_0())
        $this.baseGameStatistics.init_0()
        if ($features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)) {
            $progressCanvas.start_0()
        }
        $this.logUtil.putF_3('Demo End', $this, $this.commonStrings.RUN)
        $this.close_0()
        [DisplayChangeEventHandler]::getInstance_0().removeListener_1($this)
        $this.stopGameDemo_0()
    }
    [void] setGameState_1($gameState) {
    }
    [object] getGameState_0() {
        return $this.gameStateFactory.PLAYING_GAME_STATE
        return $null
    }
    [object] getGameCanvasRunnableInterface_0() {
        return $this.gameCanvas
        return $null
    }
    [object] isDemoLoading_0() {
        $gameCanvas_l = $this.gameCanvas
        if (([JR]::eq($gameCanvas_l, [NullGameCanvas]::getInstance_0()))) {
            return $true
        } elseif ($gameCanvas_l.isInitialized_0()) {
            return $false
        }
        return $true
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
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        if ($features.isDefault_1($openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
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
    [object] getType_0() {
        return [DemoCanvas]::TYPE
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
}


