# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class AllBinaryGameCanvas : RunnableCanvas {
    static [string] $jinterfaces = ' AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface '
    [object] $basicColorFactory = $null
    [object] $basicSetColorUtil = $null
    [object] $touchFeatureFactory = $null
    [object] $openGLFeatureFactory = $null
    [object] $touchButtonFactory = $null
    [object] $gameAdStateFactory = $null
    [object] $gameStrings = $null
    [object] $gameInputStrings = $null
    [object] $gameStateFactory = $null
    [object] $gameTickTimeDelayHelper = $null
    [object] $gameTickDisplayInfoSingleton = $null
    [object] $gameRunnable = $null
    [object] $gamePauseRunnable = $null
    [object] $formUtil = $null
    [object] $myFormUtil = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $gameSpecificPaintable = $null
    [object] $sensorGameUpdateProcessor = $null
    [object] $endGameInfo = $null
    [object] $startIntermissionInterface = $null
    [object] $endLevelIntermissionInterface = $null
    [object] $gameLayerManager = $null
    [object] $gameState = $null
    [object] $gameOver = $false
    [object] $initialized = $false
    [object] $gameStateTimeHelper = $null
    [object] $highScoresHelper = $null
    [object] $highScoreSubmitted = $false
    [object] $realHighScoresPaintable = $null
    [object] $highScoresPaintable = $null
    [object] $localPlayerGameInputList = $null
    [object] $isCheating = $false
    [object] $hashtable = $null
    [object] $isSingleKeyRepeatableProcessing = $false
    [object] $gameInitializationInterfaceFactoryInterface = $null
    [object] $touchButtonsPaintable = $null
    [object] $touchPaintable = $null
    [object] $cheatProcessor = $null
    [object] $gameInputProcessor = $null
    [object] $endGameProcessor = $null
    [object] $realEndGameProcessor = $null
    [object] $startIntermissionProcessor = $null
    [object] $realStartIntermissionProcessor = $null
    [object] $endGamePaintable = $null
    [object] $endGameStatePaintable = $null
    [object] $nonBotPaintable = $null
    [object] $intermissionPaintable = $null
    [object] $startIntermissionPaintable = $null
    [object] $mainStateProcessor = $null
    [object] $processGameProcessor = $null
    [object] $highScoresFactoryInterface = $null
    [object] $startLevel = 0
    [object] $mainMenuInputProcessor = $null
    [object] $popupMenuInputProcessor = $null
    [object] $menuInputProcessor = $null
    [object] $menuForm = $null
    [object] $formPaintable = $null
    [object] $openMenuPaintable = $null
    [object] $menuPaintable = $null
    [object] $currentTouchInputFactory = $null
    [object] $colorFillPaintable = $null
    [object] $baseGameStatistics = $null
    [object] $primaryPlayerQueue = $null
    [object] $secondaryPlayerQueue = $null
    [object] $BUILD_GAME = $null
    [object] $gameTypeFactory = $null
    [object] $screenCapture = $null
    [object] $basicMotionGesturesHandler = $null
    [object] $gameKeyEventHandler = $null
    [object] $gameBehavior = $null
    [object] $menuBehavior = $null
    [object] $progressPaintable = $null
    [object] $fontHeightP = 0
    [object] $gameCanvasStartListener = $null
    [object] $rawGameInputProcessor = $null
    [object] $rawInputProcessor = $null
    [object] $inputProcessor = $null
    [object] $YIELD_SLEEP = 0L
    static [object] $id = 0
    static [object] $TYPE = 2

    [void] initFields_AllBinaryGameCanvas() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.touchFeatureFactory = [TouchFeatureFactory]::getInstance_0()
        $this.openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $this.touchButtonFactory = [TouchButtonFactory]::getInstance_0()
        $this.gameAdStateFactory = [GameAdStateFactory]::getInstance_0()
        $this.gameStrings = [GameStrings]::getInstance_0()
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.gameTickDisplayInfoSingleton = [GameTickDisplayInfoSingleton]::getInstance_0()
        $this.gameRunnable = [GameCanvasRunnable]::new().jinit_GameCanvasRunnable_1($this)
        $this.gamePauseRunnable = [GameCanvasPauseRunnable]::new().jinit_GameCanvasPauseRunnable_1($this)
        $this.formUtil = [FormUtil]::getInstance_0()
        $this.myFormUtil = [MyFormUtil]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.gameSpecificPaintable = [NullPaintable]::getInstance_0()
        $this.sensorGameUpdateProcessor = [SingleSensorGameUpdateProcessor]::new().jinit_SingleSensorGameUpdateProcessor_0()
        $this.endGameInfo = [EndGameInfo]::new().jinit_EndGameInfo_0()
        $this.startIntermissionInterface = [Intermission]::new().jinit_Intermission_0()
        $this.endLevelIntermissionInterface = [Intermission]::new().jinit_Intermission_0()
        $this.gameLayerManager = [AllBinaryGameLayerManager]::getNullInstance_0()
        $this.gameState = $this.gameStateFactory.NO_GAME_STATE
        $this.gameStateTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.realHighScoresPaintable = [HighScoresPaintable]::new().jinit_HighScoresPaintable_0()
        $this.highScoresPaintable = [NullPaintable]::getInstance_0()
        $this.localPlayerGameInputList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.hashtable = $this.stdUtil.NULL_TABLE
        $this.gameInitializationInterfaceFactoryInterface = [BasicBuildGameInitializerFactory]::NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
        $this.touchButtonsPaintable = [NullPaintable]::getInstance_0()
        $this.touchPaintable = [NullPaintable]::getInstance_0()
        $this.cheatProcessor = [NoPlayerGameInput]::getInstance_0()
        $this.gameInputProcessor = [Processor]::getInstance_0()
        $this.endGameProcessor = [Processor]::getInstance_0()
        $this.realEndGameProcessor = [Processor]::getInstance_0()
        $this.startIntermissionProcessor = [Processor]::getInstance_0()
        $this.realStartIntermissionProcessor = [Processor]::getInstance_0()
        $this.endGamePaintable = [NullPaintable]::getInstance_0()
        $this.endGameStatePaintable = [NullPaintable]::getInstance_0()
        $this.nonBotPaintable = [NullPaintable]::getInstance_0()
        $this.intermissionPaintable = [NullPaintable]::getInstance_0()
        $this.startIntermissionPaintable = [NullInitUpdatePaintable]::getInstance_0()
        $this.mainStateProcessor = [Processor]::getInstance_0()
        $this.processGameProcessor = [Processor]::getInstance_0()
        $this.mainMenuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.popupMenuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.menuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.menuForm = [ScrollSelectionForm]::getNullScrollSelectionForm_0()
        $this.formPaintable = [NullPaintable]::getInstance_0()
        $this.openMenuPaintable = [NullPaintable]::getInstance_0()
        $this.menuPaintable = [NullPaintable]::getInstance_0()
        $this.currentTouchInputFactory = [NoButtonsTouchInputFactory]::getInstance_0()
        $this.colorFillPaintable = [ColorFillPaintableFactory]::getInstance_0().getInstance_2($this.basicColorFactory.BLACK, $true)
        $this.baseGameStatistics = [GameStatisticsFactory]::getInstance_0()
        $this.primaryPlayerQueue = [PrimaryPlayerQueueFactory]::getInstance_0()
        $this.secondaryPlayerQueue = [SecondaryPlayerQueueFactory]::getInstance_0()
        $this.BUILD_GAME = 'buildGame'
        $this.gameTypeFactory = [GameTypeFactory]::getInstance_0()
        $this.screenCapture = [ScreenCaptureFactory]::getInstance_0()
        $this.basicMotionGesturesHandler = [BasicMotionGesturesHandler]::getInstance_0()
        $this.gameKeyEventHandler = [GameKeyEventHandler]::getInstance_0()
        $this.progressPaintable = [ProgressCanvasFactory]::getLazyInstance_0()
        $this.gameCanvasStartListener = [NullDemoPaintable]::NULL_DEMO_PAINTABLE
        $this.rawGameInputProcessor = [GameCanvasInputProcessor]::new().jinit_GameCanvasInputProcessor_1($this)
        $this.rawInputProcessor = [FormInputProcessor]::new().jinit_FormInputProcessor_1($this)
        $this.inputProcessor = $this.getRawGameInputProcessor_0()
        $this.YIELD_SLEEP = 100L
    }
    [object] jinit_AllBinaryGameCanvas_5($commandListener_l, $gameLayerManager_l, $highScoresFactoryInterface_l, $gameInitializationInterfaceFactoryInterface_l, $buffered) {
        $this.jinit_RunnableCanvas_3($commandListener_l, [CanvasStrings]::getInstance_0().EMPTY_CHILD_NAME_LIST, $true)
        $this.initFields_AllBinaryGameCanvas()
        $this.highScoresHelper = $highScoresFactoryInterface_l.createHighScoresHelper_0()
        $this.gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface_l
        $this.init_2($gameLayerManager_l, $buffered)
        $this.highScoresFactoryInterface = $highScoresFactoryInterface_l
        if ((([JR]::eq($this.gameLayerManager.getGameInfo_0().getGameType_0(), $this.gameTypeFactory.BOT)) -or ([JR]::eq($this.gameLayerManager.getGameInfo_0().getGameType_0(), $this.gameTypeFactory.NONE)))) {
            $this.gameBehavior = [DemoGameBehavior]::getInstance_0()
            $this.menuBehavior = [BaseMenuBehavior]::getInstance_0()
        } else {
            $this.gameBehavior = [BaseGameBehavior]::getInstance_0()
            $this.menuBehavior = $this.getInGameMenuBehavior_0()
        }
        $this.initPopupMenu_0()
        $this.initMenu_0()
        $this.initSpecialPaint_0()
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        try {
            $font = $graphics.getFont_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1($this.canvasStrings.FD_WIDTH).appendint_1([MyFontProcessor]::defaultCharWidth_1($font)).append_1($this.canvasStrings.FD_HEIGHT).appendint_1($font.getHeight_0()).toString_0(), $this, $this.canvasStrings.UPDATE_MEASUREMENT)
            $this.fontHeightP = $font.getHeight_0()
            $this.myFormUtil.updateMeasurement_1($graphics)
            $popupMenuRectangle = $this.myFormUtil.getPopupMenuRectangle_0()
            $basicPopupMenuPaintable = ($this.getOpenMenuPaintable_0())
            $basicPopupMenuPaintable.init_1($popupMenuRectangle)
            if ((-not [JR]::eq($this.getPopupMenuInputProcessor_0(), [NoMenuInputProcessor]::getInstance_0()))) {
                $popupMenuInputProcessor_l = ($this.getPopupMenuInputProcessor_0())
                $popupMenuInputProcessor_l.init_1($popupMenuRectangle)
            }
            $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
        } catch {
            $jcaughtN108099 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN108099, [Exception])) {
                $e = $jcaughtN108099
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN108099
            }
        }
    }
    [object] getInGameMenuBehavior_0() {
        return [InGameMenuBehavior]::getInstance_0()
        return $null
    }
    [void] setCurrentThread_0() {
        if ([J2MEUtil]::isHTML_0()) {
            ([RunnableCanvas]$this).setCurrentThreadFake_0()
        } else {
            ([RunnableCanvas]$this).setCurrentThread_0()
        }
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1([DisplayInfoSingleton]::getInstance_0().toString_0()).toString_0(), $this, $this.canvasStrings.UPDATE_MEASUREMENT)
            $this.myFontProcessor = $this.updateMyFontProcessor
            $this.menuBehavior.onDisplayChangeEvent_2($this, $displayChangeEvent)
        } catch {
            $jcaughtN109205 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN109205, [Exception])) {
                $e = $jcaughtN109205
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN109205
            }
        }
    }
    [void] updateMenuFromEvent_1($displayChangeEvent) {
        $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
        $rectangle = $this.formUtil.createFormRectangle_0()
        $this.menuForm.init_2($rectangle, $formType)
        if ((-not [JR]::eq($this.currentTouchInputFactory, [NoButtonsTouchInputFactory]::getInstance_0()))) {
            $this.touchButtonFactory.toggle_2($this.isPaused_0(), $this.currentTouchInputFactory.getList_0())
        }
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] processSleep_0() {
        ([RunnableCanvas]$this).processSleep_0()
        if ([AllBinaryMediaManager]::update_0()) {
            if ((-not $this.primaryPlayerQueue.process_0())) {
                $this.secondaryPlayerQueue.process_0()
            }
        }
        if (($this.menuInputProcessor.processInputList_0() -ne [JR]::i32(-1))) {
            $this.runnableCanvasRefreshHelper.process_0()
        }
    }
    [void] initPopupMenu_0() {
        if (([JR]::eq($this.popupMenuInputProcessor, [NoMenuInputProcessor]::getInstance_0()))) {
            $features = [Features]::getInstance_0()
            $popupMenuRectangle = $this.myFormUtil.getPopupMenuRectangle_0()
            if ($features.isFeature_1($this.touchFeatureFactory.TOUCH_ENABLED)) {
                $this.setOpenMenuPaintable_1([BasicPopupMenuPaintable]::new().jinit_BasicPopupMenuPaintable_3($popupMenuRectangle, $this.gameLayerManager.getBackgroundBasicColor_0(), $this.gameLayerManager.getForegroundBasicColor_0()))
                $this.setPopupMenuInputProcessor_1([PopupMenuInputProcessor]::new().jinit_PopupMenuInputProcessor_4([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1), $this, $popupMenuRectangle))
            }
        } else {
        }
    }
    [void] initMenu_0() {
        try {
            $this.menuBehavior.initMenu_1($this)
        } catch {
            $jcaughtN110560 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN110560, [Exception])) {
                $e = $jcaughtN110560
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'initMenu', $e)
            } else {
                throw $jcaughtN110560
            }
        }
    }
    [void] initMenu2_0() {
        $this.closeMenu_0()
        $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
        $gameLimitedCommandTextItemArrayFactory = [GameLimitedCommandTextItemArrayFactory]::getInstance_0()
        $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0()
        $items = $commandTextItemArrayFactory.getInstance_3($this.getCommandStack_0(), $this.gameLayerManager.getBackgroundBasicColor_0(), $this.gameLayerManager.getForegroundBasicColor_0())
        $rectangle = $this.formUtil.createFormRectangle_0()
        $this.setMenuForm_1([CommandCurrentSelectionFormFactory]::getInstance_8([StringUtil]::getInstance_0().EMPTY_STRING, $items, $rectangle, $formType, 25, $false, $this.gameLayerManager.getBackgroundBasicColor_0(), $this.gameLayerManager.getForegroundBasicColor_0()))
        $scrollSelectionForm = $this.getMenuForm_0()
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($this.touchFeatureFactory.TOUCH_ENABLED)) {
            $this.mainMenuInputProcessor = [PopupCommandFormInputProcessor]::new().jinit_PopupCommandFormInputProcessor_5([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1), $this, $scrollSelectionForm, $this.getPopupMenuInputProcessor_0())
        } else {
        }
        $this.setMenuInputProcessor_1($this.getPopupMenuInputProcessor_0())
        if ((-not [JR]::eq($scrollSelectionForm, [ScrollSelectionFormNoneFactory]::getInstance_0()))) {
            $this.setFormPaintable_1([FormPaintable]::new().jinit_FormPaintable_1($scrollSelectionForm))
        } else {
        }
        $this.closeMenu_0()
    }
    [void] updateMenu_0() {
        try {
            $this.menuBehavior.updateMenu_1($this)
        } catch {
            $jcaughtN111601 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN111601, [Exception])) {
                $e = $jcaughtN111601
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'initMenu', $e)
            } else {
                throw $jcaughtN111601
            }
        }
    }
    [void] updateMenu2_0() {
        $scrollSelectionForm = $this.getMenuForm_0()
        $scrollSelectionForm.deleteAll_0()
        $gameLimitedCommandTextItemArrayFactory = [GameLimitedCommandTextItemArrayFactory]::getInstance_0()
        $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0()
        $items = $commandTextItemArrayFactory.getInstance_3($this.getCommandStack_0(), $this.gameLayerManager.getBackgroundBasicColor_0(), $this.gameLayerManager.getForegroundBasicColor_0())
        $size = $items.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $scrollSelectionForm.append_1($items[$index])
        }
        $formType = [FormTypeFactory]::getInstance_0().getFormType_0()
        $rectangle = $this.formUtil.createFormRectangle_0()
        $scrollSelectionForm.init_2($rectangle, $formType)
    }
    [void] pause_0() {
        $this.gameBehavior.pause_1($this)
        $this.closeMenu_0()
        ([RunnableCanvas]$this).pause_0()
        $this.touchButtonFactory.toggle_2($this.isPaused_0(), [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())
        $this.tsUtil.gc_0()
    }
    [void] unPause_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.gameStrings.UNPAUSE)
        $this.closeMenu_0()
        $this.tsUtil.gc_0()
        ([RunnableCanvas]$this).unPause_0()
        $this.touchButtonFactory.toggle_2($this.isPaused_0(), [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())
        $this.gameBehavior.unPause_1($this)
    }
    [object] isPausable_0() {
        if (([JR]::eq([CurrentDisplayableFactory]::getInstance_0().getUsedRunnable_0(), [NullWaitGameRunnable]::getInstance_0()))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] popupMenu_0() {
        $this.menuBehavior.popupMenu_1($this)
    }
    [void] popupMenu2_0() {
        $this.primaryPlayerQueue.add_1([SelectSound]::getInstance_0())
        $this.setMenuPaintable_1($this.getFormPaintable_0())
        $this.setMenuInputProcessor_1($this.mainMenuInputProcessor)
        $this.basicMotionGesturesHandler.addListenerInterface_1($this.mainMenuInputProcessor)
        $this.gameKeyEventHandler.addListener_1($this.mainMenuInputProcessor)
    }
    [void] toggleMenu_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.gameStrings.TOGGLE_MENU)
        if (([JR]::eq($this.getMenuPaintable_0(), $this.getOpenMenuPaintable_0()))) {
            $this.pause_0()
            $this.updateMenu_0()
            $this.popupMenu_0()
        } elseif (([JR]::eq($this.getMenuPaintable_0(), $this.getFormPaintable_0()))) {
            $this.primaryPlayerQueue.add_1([SelectSound]::getInstance_0())
            $this.unPause_0()
        }
    }
    [void] closeMenu_0() {
        $this.menuBehavior.closeMenu_1($this)
    }
    [void] closeMenu2_0() {
        $this.setMenuPaintable_1($this.getOpenMenuPaintable_0())
        $this.basicMotionGesturesHandler.removeListener_1($this.mainMenuInputProcessor)
        $this.gameKeyEventHandler.removeListener_1($this.mainMenuInputProcessor)
        $this.setMenuInputProcessor_1($this.getPopupMenuInputProcessor_0())
    }
    [void] open_0() {
        $this.basicMotionGesturesHandler.addListenerInterface_1($this.menuInputProcessor)
        $this.gameKeyEventHandler.addListener_1($this.menuInputProcessor)
    }
    [void] close_0() {
        $this.basicMotionGesturesHandler.removeListener_1($this.menuInputProcessor)
        $this.gameKeyEventHandler.removeListener_1($this.menuInputProcessor)
        $this.primaryPlayerQueue.clear_0()
        $this.secondaryPlayerQueue.clear_0()
    }
    [void] processorInit_0() {
        $this.setMainStateProcessor_1([Processor]::getInstance_0())
        $this.setProcessGameProcessorInit_0()
    }
    [void] setProcessGameProcessorInit_0() {
        $this.setProcessGameProcessor_1([GameProcessor]::new().jinit_GameProcessor_1($this))
    }
    [void] initSpecialPaint_0() {
        $this.menuBehavior.initSpecialPaint_1($this)
    }
    [void] init_2($gameLayerManager_l, $buffered) {
        $this.gameStateTimeHelper.setStartTimeTNT_0()
        $this.setHighScoreSubmitted_1($false)
        $this.setLayerManager_1($gameLayerManager_l)
        if ((-not $buffered)) {
            $BUFF_MESSAGE = 'XXX Not Buffering Causes Concurrency Issues XXX'
            $this.logUtil.putF_3($BUFF_MESSAGE, $this, $this.commonStrings.CONSTRUCTOR)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Buffering is disabled'))
        }
        $this.setGameInputProcessor_1([Processor]::getInstance_0())
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1([GameFeatureFactory]::getInstance_0().CHEATING)) {
            $this.isCheating = $true
            $this.cheatProcessor = [CheatGameInputProcessor]::new().jinit_CheatGameInputProcessor_1($this)
            $this.gameKeyEventHandler.addListener_1($this.cheatProcessor)
        } else {
            $this.isCheating = $false
            $this.cheatProcessor = [NoPlayerGameInput]::getInstance_0()
        }
        $this.realEndGameProcessor = [EndGameProcessor]::new().jinit_EndGameProcessor_1($this)
        $this.setEndGameProcessor_1([Processor]::getInstance_0())
        $this.realStartIntermissionProcessor = [StartIntermissionProcessor]::new().jinit_StartIntermissionProcessor_1($this)
        $this.startIntermissionProcessor = [Processor]::getInstance_0()
        $this.setEndGameStatePaintable_1([EndGamePaintable]::new().jinit_EndGamePaintable_1($this))
        $this.setEndGamePaintable_1([NullPaintable]::getInstance_0())
        $this.setIntermissionPaintable_1([NullPaintable]::getInstance_0())
        $this.getStartIntermissionInterface_0().setListener_1($this)
    }
    [void] notifyIntermission_1($enable) {
        if ($enable) {
            $this.startIntermissionProcessor = $this.realStartIntermissionProcessor
        } else {
            $this.startIntermissionProcessor = [Processor]::getInstance_0()
        }
        if ($enable) {
            $this.setIntermissionPaintable_1($this.getStartIntermissionPaintable_0())
        } else {
            $this.setIntermissionPaintable_1([NullPaintable]::getInstance_0())
        }
    }
    [void] mediaInit_0() {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
    [void] initConfigurable_1($abeClientInformation) {
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.addNormalPortion_2(50, 'Setting Configurables')
        [GameInitializationUtil]::getInstance_0().initGame_3($abeClientInformation, $this, $this.gameInitializationInterfaceFactoryInterface)
        $gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        $changedGameFeatureListener = [ChangedGameFeatureListener]::getInstance_0()
        if ($changedGameFeatureListener.isChangedFeature_1($gameFeatureFactory.SOUND)) {
            $features = [Features]::getInstance_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Sound Changing To: ').appendboolean_1($features.isFeature_1($gameFeatureFactory.SOUND)).toString_0(), $this, 'initConfigurable')
            $this.mediaInit_0()
            $changedGameFeatureListener.remove_1($gameFeatureFactory.SOUND)
        }
        $sensorFeatureFactory = [SensorFeatureFactory]::getInstance_0()
        if ((($changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.ORIENTATION_SENSORS) -or $changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.NO_ORIENTATION)) -or $changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))) {
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.NO_ORIENTATION)
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.ORIENTATION_SENSORS)
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)
        }
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        $this.loadResourceLoadingLevel_1($resourceLoadingLevelFactory.LOAD_GAME)
    }
    [void] initApp_1($abeClientInformation) {
        $this.initConfigurable_1($abeClientInformation)
        $this.processorInit_0()
        $this.sensorGameUpdateProcessor.process_1($this.gameLayerManager)
        $this.sensorGameUpdateProcessor.sendNotifications_1($this.gameLayerManager)
        $this.initTouch_0()
    }
    [void] initTouch_0() {
        $gameInitializedEvent = [GameInitializationUtil]::getInstance_0().EVENT
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        $gameInitializedEvent.setResourceLoadingLevel_1($resourceLoadingLevelFactory.LOAD_TOUCH)
        [GameInitializedEventHandler]::getInstance_0().fireEvent_1($gameInitializedEvent)
        $this.touchButtonFactory.defaultList_0()
        $this.updateTouch_0()
        $this.postInitTouch_0()
    }
    [void] updateCurrentTouchInputFactory_1($nextTouchInput) {
        if ((-not [JR]::eq($nextTouchInput, $this.currentTouchInputFactory))) {
            $this.currentTouchInputFactory = $nextTouchInput
            [PreLogUtil]::put_3($this.currentTouchInputFactory.toString_0(), $this, $this.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
            $this.touchButtonFactory.toggle_2($this.isPaused_0(), $this.currentTouchInputFactory.getList_0())
        }
    }
    [void] updateTouch_0() {
        $this.gameBehavior.updateTouch_1($this)
    }
    [void] updateTouch2_0() {
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if (([JR]::i32($this.gameLayerManager.getGameInfo_0().getCurrentLevel_0() - $this.getStartLevel_0()) -eq 1)) {
                $this.setTouchPaintableP_1([NullPaintable]::getInstance_0())
            }
        }
    }
    [void] postInitTouch_0() {
        $this.setTouchButtonsPaintable_1([TouchButtonsPaintableFactory]::getInstance_1($this.gameLayerManager.getForegroundBasicColor_0()))
        $this.updateScreenButtonPaintable_0()
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommands_0()
        $this.setCommandListener_1($cmdListener)
    }
    [void] addCommands_0() {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $myCommandsFactory = [MyCommandsFactory]::getInstance_0()
        if ((-not [JR]::eq([DebugFactory]::getInstance_0(), [NoDebug]::getInstance_0()))) {
            $this.addCommand_1($gameCommandsFactory.START_TRACE)
        }
        $this.addCommand_1($gameCommandsFactory.RESTART_COMMAND)
        $this.addCommand_1($myCommandsFactory.PAUSE_COMMAND)
        $this.addCommand_1($gameCommandsFactory.QUIT_COMMAND)
        $isOverScan = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0().isOverScan_0()
        if ([J2MEUtil]::isHTML_0()) {
        } elseif ([SWTUtil]::isSWT) {
        } elseif ((-not $isOverScan)) {
            if (([TouchScreenFactory]::getInstance_0().isTouch_0() -and [InGameFeatures]::new().jinit_InGameFeatures_0().isAny_0())) {
                $this.addCommand_1([InGameOptionsForm]::DISPLAY)
            }
            $this.addCommand_1($gameCommandsFactory.SAVE)
            $this.addCommand_1($gameCommandsFactory.DISPLAY_LOAD_FORM)
        }
    }
    [void] itemStateChanged_1($item) {
        try {
            $itemLabel = $item.getLabel_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonLabels.ITEM_LABEL).append_1($itemLabel).toString_0(), $this, 'itemStateChanged')
            if ([JR]::instanceOf($item, [ChoiceGroup])) {
                $gameFeatureUtil = [GameFeatureUtil]::getInstance_0()
                if ($gameFeatureUtil.isExclusive_1($itemLabel)) {
                    $gameFeatureUtil.updateExclusiveForChoiceGroup_1($item)
                } else {
                    $gameFeatureUtil.updateMultiple_1($item)
                }
            }
            $this.sensorGameUpdateProcessor.process_1($this.gameLayerManager)
            $this.updateTouch_0()
            $this.updateScreenButtonPaintable_0()
            $this.sensorGameUpdateProcessor.sendNotifications_1($this.gameLayerManager)
        } catch {
            $jcaughtN118214 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN118214, [Exception])) {
                $e = $jcaughtN118214
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'itemStateChanged', $e)
            } else {
                throw $jcaughtN118214
            }
        }
    }
    [void] updateScreenButtonPaintable_0() {
        $this.gameBehavior.updateScreenButtonPaintable_1($this)
    }
    [void] updateScreenButtonPaintable2_0() {
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            $this.setTouchPaintableP_1($this.getTouchButtonsPaintable_0())
            $this.setStartLevel_1($this.gameLayerManager.getGameInfo_0().getCurrentLevel_0())
        } elseif ($features.isFeature_1($this.touchFeatureFactory.SHOW_SCREEN_BUTTONS)) {
            $this.setTouchPaintableP_1($this.getTouchButtonsPaintable_0())
        } elseif ($features.isFeature_1($this.touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            $this.setTouchPaintableP_1([NullPaintable]::getInstance_0())
        } else {
            $this.setTouchPaintableP_1([NullPaintable]::getInstance_0())
        }
    }
    [object] getLayerManager_0() {
        return $this.gameLayerManager
        return $null
    }
    [void] setLayerManager_1($layerManager) {
        $this.gameLayerManager = $layerManager
    }
    [object] isGameOver_0() {
        return $this.gameOver
        return $null
    }
    [void] setGameOver_1($gameOver_l) {
        $this.gameOver = $gameOver_l
    }
    [void] processGameOver_0() {
        [PreLogUtil]::put_3($this.commonStrings.START, $this, $this.gameStrings.SET_GAME_OVER)
        $this.setGameOver_1($true)
        $this.removePauseCommand_0()
        $this.setGameState_1($this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
        $this.setEndGamePaintable_1($this.getEndGameStatePaintable_0())
    }
    [object] isHighScoreSubmitted_0() {
        return $this.highScoreSubmitted
        return $null
    }
    [void] setHighScoreSubmitted_1($highScoreSubmitted_l) {
        $this.highScoreSubmitted = $highScoreSubmitted_l
        if ($highScoreSubmitted_l) {
            $this.highScoresHelper.setSelectedHighScores_1([NullHighScoresSingletonFactory]::getInstance_0())
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('isHighScoreSubmitted: ').appendboolean_1($highScoreSubmitted_l).toString_0(), $this, 'setHighScoreSubmitted')
    }
    [object] getGameState_0() {
        return $this.gameState
        return $null
    }
    [void] setGameState_1($gameState_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameStrings.GAME_STATE).append_1($this.stringUtil.toString_1($gameState_l)).toString_0(), $this, $this.gameStrings.SET_GAME_STATE)
        $this.gameState = $gameState_l
        $this.gameStateTimeHelper.setStartTimeTNT_0()
        $this.updateEndGameProcessor_0()
        $this.updateGameKeyEventProcessor_0()
        $this.gameBehavior.setGameState_1($this)
    }
    [void] updateGameState_0() {
        $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
        $gameAdState.processAdState_2($this.gameState, $this.gameLayerManager.getGameInfo_0().getGameType_0())
        if ((-not [JR]::eq($this.gameState, $this.gameStateFactory.PLAYING_GAME_STATE))) {
            $gameAdState.processPageAdState_0()
        }
    }
    [void] updateGameKeyEventProcessor_0() {
        if (((-not [JR]::eq($this.getGameState_0(), $this.gameStateFactory.PLAYING_GAME_STATE)) -or $this.isCheating)) {
        } else {
        }
    }
    [void] removeAllGameKeyInputListenersOnBuild_0() {
        $this.removeAllGameKeyInputListeners_0()
    }
    [void] removeAllGameKeyInputListeners_0() {
        $this.gameBehavior.removeAllGameKeyInputListeners_1($this)
    }
    [void] removeAllGameKeyInputListeners2_0() {
        $this.logUtil.putF_3('Remove PlayerInput Listeners', $this, 'removeAllGameKeyInputListeners')
        $index = [JR]::i32($this.localPlayerGameInputList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $playerGameInput = $this.localPlayerGameInputList.get_1($index)
            $this.removeKeyInputListener_1($playerGameInput)
            $playerGameInput.removeNonAIInputGameKeyEvents_0()
        }
    }
    [void] removeKeyInputListener_1($playerGameInput) {
        $this.gameKeyEventHandler.removeListener_1($playerGameInput)
    }
    [void] updateEndGameProcessor_0() {
        $this.gameBehavior.updateEndGameProcessor_1($this)
    }
    [void] updateEndGameProcessor2_0() {
        if ((([JR]::eq($this.getGameState_0(), $this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)) -or ([JR]::eq($this.getGameState_0(), $this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)))) {
            $this.setEndGameProcessor_1($this.realEndGameProcessor)
        } else {
            $this.setEndGameProcessor_1([Processor]::getInstance_0())
        }
    }
    [void] buildGameInit_1($isPortion) {
    }
    [void] cleanupGame_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CLEANUP)
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.addNormalPortion_2(10, 'Cleaning Up')
        $this.primaryPlayerQueue.clear_0()
        $this.secondaryPlayerQueue.clear_0()
        [GameLevelDisplayChangeEventListenersFactory]::getInstance_0().clear_0()
    }
    [void] loadResourceLoadingLevel_1($resourceLoadingLevel) {
        $gameInitializedEvent = [GameInitializationUtil]::getInstance_0().EVENT
        $gameInitializedEvent.setResourceLoadingLevel_1($resourceLoadingLevel)
        [GameInitializedEventHandler]::getInstance_0().fireEvent_1($gameInitializedEvent)
    }
    [void] loadResources_1($level) {
        $gameInitializedEvent = [GameInitializationUtil]::getInstance_0().EVENT
        $gameInitializedEvent.setLevel_1($level)
        [GameInitializedEventHandler]::getInstance_0().fireEvent_1($gameInitializedEvent)
    }
    [void] updateColor_0() {
    }
    [void] buildGame_1($portion) {
        $this.screenCapture.endRecording_0()
        $this.screenCapture.startRecording_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $features = [Features]::getInstance_0()
        $progressCanvas.addNormalPortion_2($portion, 'Generic Build')
        $this.removeAllGameKeyInputListenersOnBuild_0()
        $this.updateTouch_0()
        $progressCanvas.addNormalPortion_2($portion, 'High Scores')
        $this.highScoresFactoryInterface.fetchHighScores_2($this.gameLayerManager.getGameInfo_0(), $this.highScoresHelper)
        $this.setHighScoresPaintable_1([NullPaintable]::getInstance_0())
        $progressCanvas.addNormalPortion_2($portion, 'Finishing.')
        $this.getEndGameInfoP_0().update_2($this.getLayerManager_0().getGameInfo_0(), $this)
        $this.isSingleKeyRepeatableProcessing = $features.isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS)
        $this.setGameOver_1($false)
        $progressCanvas.addNormalPortion_2($portion, 'Finishing..')
        $this.updateColor_0()
        $this.getStartIntermissionPaintable_0().update_0()
        if ((-not $this.isRunningInAnotherThread_0())) {
            return
        }
        $progressCanvas.addNormalPortion_2($portion, 'Finishing...')
        if (($this.isMainCanvas_0() -or (-not $this.isInitialized_0()))) {
            if ($features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)) {
                if ((-not [JR]::isNull($this.getCustomCommandListener_0()))) {
                    $progressCanvas.end_0()
                }
            } else {
                $progressCanvas.end_0()
            }
            $this.setInitialized_1($true)
        }
        if (([JR]::eq($this.getCustomCommandListener_0(), [NullCommandListener]::NULL_COMMAND_LISTENER))) {
            $this.logUtil.putF_3('Show Game Paintable in DemoCanvas Thread', $this, $this.BUILD_GAME)
            $this.gameCanvasStartListener.showGamePaintable_0()
        } else {
            $this.logUtil.putF_3('No GameCanvasStartListener', $this, $this.BUILD_GAME)
        }
        $this.colorFillPaintable.setBasicColorP_1($this.gameLayerManager.getBackgroundBasicColor_0())
        $this.gameBehavior.buildGame_1($this)
    }
    [void] buildGame2_0() {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS).appendint_1($this.localPlayerGameInputList.size_0()).toString_0(), $this, $this.BUILD_GAME)
        $playerGameInput = $null
        $index = [JR]::i32($this.localPlayerGameInputList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $playerGameInput = $this.localPlayerGameInputList.get_1($index)
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.ENABLE_PLAYER_GAME_INPUT).append_1($playerGameInput.toString_0()).toString_0(), $this, $this.BUILD_GAME)
            $playerGameInput.removeNonAIInputGameKeyEvents_0()
            $this.addKeyInputListener_1($playerGameInput)
        }
    }
    [void] addKeyInputListener_1($playerGameInput) {
        [GameKeyEventHandler]::getInstance_0().addListenerForPlayer_2($playerGameInput, $playerGameInput.getPlayerInputId_0())
    }
    [void] setGameCanvasStartListener_1($gameCanvasStartListener_l) {
        $this.gameCanvasStartListener = $gameCanvasStartListener_l
    }
    [void] loadState_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.LOAD)
        $hashtable_l = $this.getLoadStateHashtable_0()
        if (((-not [JR]::isNull($hashtable_l)) -and ($hashtable_l.size_0() -gt 0))) {
            $levelAsString = $hashtable_l.get_1([GameInfo]::LEVEL_NAME)
            $level = [JInteger]::valueOf_1($levelAsString).intValue_0()
            $gameInfo = $this.gameLayerManager.getGameInfo_0()
            $gameInfo.setCurrentLevel_1($level)
        }
    }
    [object] getLoadStateHashtable_0() {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonLabels.START_LABEL).append_1($this.stringUtil.toString_1($this.hashtable)).toString_0(), $this, 'getLoadStateHashtable')
        return $this.hashtable
        return $null
    }
    [void] setLoadStateHashtable_1($hashtable_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonLabels.START_LABEL).append_1($this.stringUtil.toString_1($hashtable_l)).toString_0(), $this, 'setLoadStateHashtable')
        $this.hashtable = $hashtable_l
    }
    [object] getCurrentStateHashtable_0() {
        $hashtable_l = $this.stdUtil.createHashtable_0()
        $level = $this.gameLayerManager.getGameInfo_0().getCurrentLevel_0()
        $hashtable_l.put_2([GameInfo]::LEVEL_NAME.toString_0(), [JInteger]::toString_1($level))
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('End: ').append_1($this.stringUtil.toString_1($hashtable_l)).toString_0(), $this, 'getCurrentStateHashtable')
        return $hashtable_l
        return $null
    }
    [void] paintGameOver_1($graphics) {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
    [void] draw_1($graphics) {
        $this.colorFillPaintable.paint_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.gameLayerManager.getForegroundBasicColor_0())
        $this.gameSpecificPaintable.paint_1($graphics)
    }
    [void] clear_1($graphics) {
        $this.colorFillPaintable.paint_1($graphics)
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $this.baseGameStatistics.nextRefresh_0()
        $this.draw_1($graphics)
        $this.menuPaintable.paint_1($graphics)
        $this.progressPaintable.paint_1($graphics)
    }
    [void] paintThreed_1($graphics) {
    }
    [void] processEndLevelIntermissionGameState_0() {
    }
    [void] nonBotPaint_1($graphics) {
        $this.endGamePaintable.paint_1($graphics)
        $this.intermissionPaintable.paint_1($graphics)
        $this.paintIntermission_1($graphics)
        $this.touchPaintable.paint_1($graphics)
    }
    [void] paintIntermission_1($graphics) {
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
        $this.inputProcessor.keyPressedByDevice_2($keyCode, $deviceId)
    }
    [void] keyRepeatedByDevice_2($keyCode, $deviceId) {
        if ($this.isSingleKeyRepeatableProcessing) {
            $this.inputProcessor.keyPressedByDevice_2($keyCode, $deviceId)
        }
    }
    [void] keyReleasedByDevice_2($keyCode, $deviceId) {
        $this.inputProcessor.keyReleasedByDevice_3($this, $keyCode, $deviceId)
    }
    [void] handleRawKey_3($keyCode, $deviceId, $repeated) {
    }
    [object] endProgress_1($isProgress) {
        $portion = 30
        if (($isProgress -and $this.isMainCanvas_0())) {
            $myCommandsFactory = [MyCommandsFactory]::getInstance_0()
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $progressCanvas.start_0()
            $this.getCustomCommandListener_0().commandAction_2($myCommandsFactory.SET_DISPLAYABLE, $progressCanvas)
            $portion = 4
        }
        return $portion
        return $null
    }
    [void] processPlayingGame_0() {
        $this.cheatProcessor.update_0()
        $this.sensorGameUpdateProcessor.getInputSensor_0().update_0()
        $this.gameInputProcessor.process_0()
        $this.gameLayerManager.process_0()
        $this.startIntermissionProcessor.process_0()
    }
    [void] threadInit_0() {
    }
    [void] processGame_0() {
        ([RunnableCanvas]$this).process_0()
        if ([AllBinaryMediaManager]::update_0()) {
            if ((-not $this.primaryPlayerQueue.process_0())) {
                $this.secondaryPlayerQueue.process_0()
            }
        }
        $this.mainStateProcessor.process_0()
        $this.menuInputProcessor.processInputList_0()
        $this.endGameProcessor.process_0()
        $this.baseGameStatistics.nextFrame_0()
    }
    [void] notifyDonePainting_0() {
        if ($true) {
            $this.threadObjectUtil.notifyObject_1($this)
        }
    }
    [void] shouldWait_0() {
        $features = [Features]::getInstance_0()
        if ([AndroidUtil]::isAndroid_0()) {
        } elseif ($features.isFeature_1($this.openGLFeatureFactory.OPENGL_2D)) {
        } else {
            if ($features.isDefault_1($this.openGLFeatureFactory.OPENGL)) {
                $openGLImageSpecificFactory = [OpenGLImageSpecificFactory]::getInstance_0()
                while ($openGLImageSpecificFactory.updating) {
                    [Thread]::sleep_1($this.YIELD_SLEEP)
                }
            }
        }
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2(50, 'Game Thread')
            $this.setCurrentThread_0()
            $this.setRunning_1($true)
            if (([JR]::eq($this.getCustomCommandListener_0(), [NullCommandListener]::NULL_COMMAND_LISTENER))) {
                [Thread]::sleep_1($this.YIELD_SLEEP)
            }
            $this.shouldWait_0()
            $this.threadInit_0()
            if (([JR]::eq($this.getCustomCommandListener_0(), [NullCommandListener]::NULL_COMMAND_LISTENER))) {
                [Thread]::sleep_1($this.YIELD_SLEEP)
            }
            $this.open_0()
            $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
            $gameAdState.init_0()
            $gameAdState.setGameIsReady_1($true)
            $this.gameBehavior.run_1($this)
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN128297 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN128297, [Exception])) {
                $e = $jcaughtN128297
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN128297
            }
        }
    }
    [void] run2_0() {
        $features = [Features]::getInstance_0()
        if (($features.isDefault_1($this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) -or [J2MEUtil]::isHTML_0())) {
            if ($features.isDefault_1($this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                $this.logUtil.putF_3($this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName_0(), $this, $this.commonStrings.RUN)
            }
            if ([J2MEUtil]::isHTML_0()) {
                $this.logUtil.putF_3([GraphicsStrings]::getInstance_0().HTML, $this, $this.commonStrings.RUN)
            }
            $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
            $currentDisplayableFactory.setRunnable_1($this.gameRunnable)
            $currentDisplayableFactory.setDisplayable_1($this)
            [OpenGLThreadUtil]::getInstance_0().onResume_0()
        } elseif ($features.isDefault_1($this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            $this.logUtil.putF_3($this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0(), $this, $this.commonStrings.RUN)
            [OpenGLThreadUtil]::getInstance_0().onResume_0()
            while ($this.isRunning_0()) {
                $this.run3_0()
            }
            $this.end_0()
        } else {
            $this.logUtil.putF_3('this thread', $this, $this.commonStrings.RUN)
            while ($this.isRunning_0()) {
                $this.run3_0()
            }
            $this.end_0()
        }
    }
    [void] run3_0() {
        $this.loopTimeHelper.setStartTime_1($this.gameTickTimeDelayHelper.setStartTime_0())
        $this.gameTickDisplayInfoSingleton.update_0()
        $this.processGame_0()
        $this.processLoopSleep_0()
    }
    [void] setRunning_1($running_l) {
        ([RunnableCanvas]$this).setRunning_1($running_l)
        try {
            $features = [Features]::getInstance_0()
            if ($running_l) {
            } else {
                if (($features.isDefault_1($this.openGLFeatureFactory.OPENGL) -or [SWTUtil]::isSWT)) {
                    if ((-not [JR]::eq($this.gameLayerManager.getGameInfo_0().getGameType_0(), $this.gameTypeFactory.BOT))) {
                        $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
                        $currentDisplayableFactory.clearRunnable_0()
                    }
                    $this.end_0()
                }
            }
        } catch {
            $jcaughtN130026 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN130026, [Exception])) {
                $e = $jcaughtN130026
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.SET_RUNNING, $e)
            } else {
                throw $jcaughtN130026
            }
        }
    }
    [void] end_0() {
        $this.screenCapture.endRecording_0()
        $this.baseGameStatistics.add_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.baseGameStatistics.toString_0()).append_1([CommonSeps]::getInstance_0().NEW_LINE).toString_0())
        $this.baseGameStatistics.init_0()
        $this.gameKeyEventHandler.removeListener_1($this.cheatProcessor)
        $this.close_0()
        $this.removeAllGameKeyInputListeners_0()
        $this.endGameThread_0()
    }
    [void] endGameThread_0() {
        [DisplayChangeEventHandler]::getInstance_0().removeListener_1($this)
        [GameLevelDisplayChangeEventListenersFactory]::getInstance_0().clear_0()
        $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
        $gameAdState.notPlayingAdState_0()
    }
    [object] createHighScore_1($score) {
        $gameInfo = $this.gameLayerManager.getGameInfo_0()
        return [HighScore]::new().jinit_HighScore_4(0, 'NONE', [GameInfo]::new().jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), [PlayerTypesFactory]::getInstance_0().PLAYER_TYPE_ONE, 0, 0), $score)
        return $null
    }
    [void] setHighScore_5($abeClientInformation, $name_l, $score, $autoSubmit, $isLast) {
        $this.gameBehavior.setHighScore_6($abeClientInformation, $this, $name_l, $score, $autoSubmit, $isLast)
    }
    [void] setHighScore2_5($abeClientInformation, $name_l, $score, $autoSubmit, $isLast) {
        $highScore = $this.createHighScore_1($score)
        $textBox = [HighScoreTextBox]::new().jinit_HighScoreTextBox_9($this.highScoresFactoryInterface, $this.highScoresHelper, $abeClientInformation, $this.gameLayerManager.getGameInfo_0(), $this.getCustomCommandListener_0(), $name_l, $highScore, $this.gameLayerManager.getBackgroundBasicColor_0(), $this.gameLayerManager.getForegroundBasicColor_0())
        if ($isLast) {
            $this.getCustomCommandListener_0().commandAction_2([GameCommandsFactory]::getInstance_0().SET_MENU_DISPLAYABLE, $textBox)
        }
        if ($autoSubmit) {
            [SecondaryThreadPool]::getInstance_0().runTask_1([SaveHighScoreRunnable]::new().jinit_SaveHighScoreRunnable_2($isLast, $textBox))
        }
    }
    [object] getGameStateTimeHelper_0() {
        return $this.gameStateTimeHelper
        return $null
    }
    [void] setInitialized_1($initialized_l) {
        $this.initialized = $initialized_l
    }
    [object] isInitialized_0() {
        return $this.initialized
        return $null
    }
    [object] getSourceId_0() {
        return [AllBinaryGameCanvas]::id
        return $null
    }
    [void] setProgressPaintable_1($paintable) {
        $this.progressPaintable = $paintable
    }
    [object] getStartIntermissionInterface_0() {
        return $this.startIntermissionInterface
        return $null
    }
    [object] getEndLevelIntermissionInterface_0() {
        return $this.endLevelIntermissionInterface
        return $null
    }
    [void] setTouchPaintableP_1($paintable) {
        $this.touchPaintable = $paintable
    }
    [object] getTouchPaintableP_0() {
        return $this.touchPaintable
        return $null
    }
    [void] setEndGamePaintable_1($endGamePaintable_l) {
        $this.endGamePaintable = $endGamePaintable_l
    }
    [object] getEndGamePaintable_0() {
        return $this.endGamePaintable
        return $null
    }
    [void] setIntermissionPaintable_1($intermissionPaintable_l) {
        $this.intermissionPaintable = $intermissionPaintable_l
    }
    [object] getIntermissionPaintable_0() {
        return $this.intermissionPaintable
        return $null
    }
    [object] getEndGameInfoP_0() {
        return $this.endGameInfo
        return $null
    }
    [void] setHighScoresPaintable_1($highScoresPaintable_l) {
        $this.highScoresPaintable = $highScoresPaintable_l
    }
    [object] getHighScoresPaintable_0() {
        return $this.highScoresPaintable
        return $null
    }
    [object] getRealHighScoresPaintable_0() {
        return $this.realHighScoresPaintable
        return $null
    }
    [void] clearPlayerGameInputList_0() {
        $playerGameInput = $null
        $index = [JR]::i32($this.localPlayerGameInputList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $playerGameInput = $this.localPlayerGameInputList.get_1($index)
            $this.gameKeyEventHandler.removeListener_1($playerGameInput)
        }
        $this.localPlayerGameInputList.clear_0()
    }
    [void] addPlayerGameInput_1($playerGameInput) {
        $this.localPlayerGameInputList.add_1($playerGameInput)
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
    [object] getStartLevel_0() {
        return $this.startLevel
        return $null
    }
    [void] setStartLevel_1($startLevel_l) {
        $this.startLevel = $startLevel_l
    }
    [void] setTouchButtonsPaintable_1($touchButtonsPaintable_l) {
        $this.touchButtonsPaintable = $touchButtonsPaintable_l
    }
    [object] getTouchButtonsPaintable_0() {
        return $this.touchButtonsPaintable
        return $null
    }
    [void] setGameInputProcessor_1($gameInputProcessor_l) {
        $this.gameInputProcessor = $gameInputProcessor_l
    }
    [object] getGameInputProcessor_0() {
        return $this.gameInputProcessor
        return $null
    }
    [void] setEndGameProcessor_1($endGameProcessor_l) {
        $this.endGameProcessor = $endGameProcessor_l
    }
    [object] getEndGameProcessor_0() {
        return $this.endGameProcessor
        return $null
    }
    [void] setEndGameStatePaintable_1($endGameStatePaintable_l) {
        $this.endGameStatePaintable = $endGameStatePaintable_l
    }
    [object] getEndGameStatePaintable_0() {
        return $this.endGameStatePaintable
        return $null
    }
    [void] setNonBotPaintableP_1($nonBotPaintable_l) {
        $this.nonBotPaintable = $nonBotPaintable_l
    }
    [object] getNonBotPaintableP_0() {
        return $this.nonBotPaintable
        return $null
    }
    [void] setStartIntermissionPaintable_1($startIntermissionPaintable_l) {
        $this.startIntermissionPaintable = $startIntermissionPaintable_l
    }
    [object] getStartIntermissionPaintable_0() {
        return $this.startIntermissionPaintable
        return $null
    }
    [void] setMainStateProcessor_1($mainStateProcessor_l) {
        $this.mainStateProcessor = $mainStateProcessor_l
    }
    [object] getMainStateProcessor_0() {
        return $this.mainStateProcessor
        return $null
    }
    [void] setProcessGameProcessor_1($processGameProcessor_l) {
        $this.processGameProcessor = $processGameProcessor_l
    }
    [object] getProcessGameProcessor_0() {
        return $this.processGameProcessor
        return $null
    }
    [void] setOpenMenuPaintable_1($openMenuPaintable_l) {
        $this.openMenuPaintable = $openMenuPaintable_l
    }
    [object] getOpenMenuPaintable_0() {
        return $this.openMenuPaintable
        return $null
    }
    [void] setPopupMenuInputProcessor_1($popupMenuInputProcessor_l) {
        $this.popupMenuInputProcessor = $popupMenuInputProcessor_l
    }
    [object] getPopupMenuInputProcessor_0() {
        return $this.popupMenuInputProcessor
        return $null
    }
    [object] getSensorGameUpdateProcessor_0() {
        return $this.sensorGameUpdateProcessor
        return $null
    }
    [object] getRawGameInputProcessor_0() {
        return $this.rawGameInputProcessor
        return $null
    }
    [object] getRawInputProcessor_0() {
        return $this.rawInputProcessor
        return $null
    }
    [void] setInputProcessor_1($inputProcessor_l) {
        $this.inputProcessor = $inputProcessor_l
    }
    [object] getInputProcessor_0() {
        return $this.inputProcessor
        return $null
    }
    [void] setMenuPaintable_1($menuPaintable_l) {
        $this.menuPaintable = $menuPaintable_l
    }
    [object] getMenuPaintable_0() {
        return $this.menuPaintable
        return $null
    }
    [void] setFormPaintable_1($formPaintable_l) {
        $this.formPaintable = $formPaintable_l
    }
    [object] getFormPaintable_0() {
        return $this.formPaintable
        return $null
    }
    [void] setGameSpecificPaintableP_1($gameSpecificPaintable_l) {
        $this.gameSpecificPaintable = $gameSpecificPaintable_l
    }
    [object] getGameSpecificPaintableP_0() {
        return $this.gameSpecificPaintable
        return $null
    }
    [object] isSingleThread_0() {
        return ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0() -or [SWTUtil]::isSWT)
        return $null
    }
    [object] isRunningInAnotherThread_0() {
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory_l = [OpenGLFeatureFactory]::getInstance_0()
        if ($features.isDefault_1($openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD)) {
            return $true
        } else {
            return $this.isRunning_0()
        }
        return $null
    }
    [object] getType_0() {
        return [AllBinaryGameCanvas]::TYPE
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


