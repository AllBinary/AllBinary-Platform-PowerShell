# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class GameMidlet : ProgressMidlet {
    static [string] $jinterfaces = ' CommandListener '
    [object] $enumerationUtil = $null
    [object] $basicColorFactory = $null
    [object] $features = $null
    [object] $midletStrings = $null
    [object] $myCommandsFactory = $null
    [object] $gameStrings = $null
    [object] $gameAdStateFactory = $null
    [object] $gameStateFactory = $null
    [object] $tsUtil = $null
    [object] $DISPLAYABLE = $null
    [object] $COMMAND_NAME = $null
    [object] $NO_COMMAND = $null
    [object] $NO_DISPLAYABLE = $null
    [object] $COMMAND_ACTION = $null
    [object] $PAUSE_APP_BACKGROUND = $null
    [object] $UN_PAUSE_APP_BACKGROUND = $null
    [object] $aboutCommandProcessor = $null
    [object] $webCommandProcessor = $null
    [object] $gameMidletStateFactory = $null
    [object] $gameStartTimeHelper = $null
    [object] $fullScreenUtil = $null
    [object] $debugInterface = $null
    [object] $allbinaryGameCanvasRunnableInterface = $null
    [object] $thread = $null
    [object] $loadGameForm = $null
    [object] $isFullScreen = $false
    [object] $resized = $false
    [object] $startedBefore = $false

    [void] initFields_GameMidlet() {
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.features = [Features]::getInstance_0()
        $this.midletStrings = [MidletStrings]::getInstance_0()
        $this.myCommandsFactory = [MyCommandsFactory]::getInstance_0()
        $this.gameStrings = [GameStrings]::getInstance_0()
        $this.gameAdStateFactory = [GameAdStateFactory]::getInstance_0()
        $this.gameStateFactory = [GameStateFactory]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.DISPLAYABLE = ' Displayable: '
        $this.COMMAND_NAME = 'command Name/Label: '
        $this.NO_COMMAND = 'No Command'
        $this.NO_DISPLAYABLE = 'No Displayable'
        $this.COMMAND_ACTION = [StringMaker]::new().jinit_StringMaker_0().append_1('GameMidlet::').append_1($this.midletStrings.COMMAND_ACTION).toString_0()
        $this.PAUSE_APP_BACKGROUND = 'pauseAppBackground'
        $this.UN_PAUSE_APP_BACKGROUND = 'unPauseAppBackground'
        $this.aboutCommandProcessor = [AboutCommandProcessor]::getInstance_0()
        $this.webCommandProcessor = [WebCommandProcessor]::getInstance_0()
        $this.gameMidletStateFactory = [GameMidletStateFactory]::getInstance_0()
        $this.gameStartTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(240)
        $this.fullScreenUtil = [FullScreenUtil]::getInstance_0()
        $this.allbinaryGameCanvasRunnableInterface = [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE
        $this.thread = [NullThread]::NULL_THREAD
        $this.startedBefore = $false
    }
    [object] jinit_GameMidlet_1($clientInformationFactory) {
        $this.jinit_ProgressMidlet_1($clientInformationFactory)
        $this.initFields_GameMidlet()
        [SmallIntegerSingletonFactory]::getInstance_0().initWithRange_2(0x291, 6)
        $this.loadGameForm = [CommandForm]::getNullCommandForm_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.init_1($this)
        [GameFeatureEventHandler]::getInstance_0().addListenerInterface_1([ChangedGameFeatureListener]::getInstance_0())
        [GamePersistanceSingleton]::getInstance_0().clear_0()
        $this.debugInterface = [DebugFactory]::getInstance_0()
        $this.init_0()
        return $this
    }
    [void] init_0() {
    }
    [void] setDemo_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] createGame_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] mediaShutdown_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] stopAll_0() {
    }
    [void] pauseApp_0() {
        $this.pauseAppBackground_1($true)
        $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
        $gameAdState.getAdvertisements_0().stopAll_0()
    }
    [void] pauseAppBackground_1($background) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.PAUSE_APP_BACKGROUND)
        if ((-not [JR]::eq($this.allbinaryGameCanvasRunnableInterface, [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE))) {
            $this.allbinaryGameCanvasRunnableInterface.pause_0()
        } else {
            $this.logUtil.putF_3('<<<<<< Null', $this, $this.PAUSE_APP_BACKGROUND)
        }
        [AllBinarySensorManager]::getInstance_0().shutdown_0()
    }
    [void] unPauseApp_0() {
        $this.unPauseAppBackground_1($true)
        $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
        $gameAdState.getAdvertisements_0().startAll_0()
    }
    [void] unPauseAppBackground_1($background) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.UN_PAUSE_APP_BACKGROUND)
        [AllBinarySensorManager]::getInstance_0().init_0()
        $gameCanvasRunnableInterface = $this.allbinaryGameCanvasRunnableInterface
        if ((-not [JR]::eq($gameCanvasRunnableInterface, [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE))) {
            $gameCanvasRunnableInterface.unPause_0()
        } else {
            $this.logUtil.putF_3('<<<<<< Null', $this, $this.UN_PAUSE_APP_BACKGROUND)
        }
    }
    [void] destroyAppInRunnable_2($unconditional, $isProgress) {
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        if ($isProgress) {
            $progressCanvas.start_0()
            $this.commandAction_2($this.myCommandsFactory.SET_DISPLAYABLE, $progressCanvas)
        }
        $this.destroyApp_1($unconditional)
        if ($isProgress) {
            $progressCanvas.end_0()
        }
    }
    [void] destroyApp_1($unconditional) {
        $METHOD_NAME = 'GameMidlet::destroyApp'
        try {
            [PreLogUtil]::put_3([GameStatisticsFactory]::getInstance_0().toString_0(), $this, $METHOD_NAME)
            $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
            $gameAdState.getAdvertisements_0().stopAll_0()
            if ((-not $this.isDestroyed_0())) {
                $this.stopGameCanvasRunnableInterface_0()
                $this.setGameCanvasRunnableInterface_1([NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE)
                $this.mediaShutdown_0()
            } else {
                $this.logUtil.putF_3('Midlet Managment Error: Midlet Should Only Be Destroyed Once', $this, $METHOD_NAME)
            }
            ([ProgressMidlet]$this).destroyApp_1($true)
            [PreLogUtil]::put_3($this.commonStrings.END, $this, $METHOD_NAME)
        } catch {
            $jcaughtN103433 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN103433, [Exception])) {
                $e = $jcaughtN103433
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $METHOD_NAME, $e)
            } else {
                throw $jcaughtN103433
            }
        }
        $this.logUtil.putF_3($this.commonStrings.END, $this, $METHOD_NAME)
    }
    [void] startApp_0() {
        try {
            $gameAdState = $this.gameAdStateFactory.getCurrentInstance_0()
            $gameAdState.getAdvertisements_0().startAll_0()
            $START_APP = 'startApp'
            $this.logUtil.putF_3($this.commonStrings.START, $this, $START_APP)
            $gameCanvasRunnableInterface = $this.allbinaryGameCanvasRunnableInterface
            if (([JR]::eq($gameCanvasRunnableInterface, [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE))) {
                $this.gameMidletStateFactory.setCurrentGameState_1($this.gameStateFactory.NO_GAME_STATE)
                $this.setDemo_0()
            } else {
                $this.logUtil.putF_3('GameCanvasRunnableInterface is available', $this, $START_APP)
                if (([JR]::eq($gameCanvasRunnableInterface, $this.getCurrentDisplayable_0()))) {
                    $this.unPauseAppBackground_1($false)
                } else {
                    $this.logUtil.putF_3('GameCanvasRunnableInterface is not current displayable', $this, $START_APP)
                }
            }
        } catch {
            $jcaughtN104012 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN104012, [Exception])) {
                $e = $jcaughtN104012
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'startApp', $e)
            $this.destroyApp_1($false)
            $this.notifyDestroyed_0()
            } else {
                throw $jcaughtN104012
            }
        }
    }
    [void] commandAction_2($command, $displayable_l) {
        try {
            $displayableAsString = $this.NO_DISPLAYABLE
            if ((-not [JR]::isNull($displayable_l))) {
                $displayableAsString = $displayable_l.toString_0()
            }
            $label = $this.NO_COMMAND
            if ((-not [JR]::isNull($command))) {
                $label = $command.getLabel_0()
            }
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.COMMAND_NAME).append_1($label).append_1($this.DISPLAYABLE).append_1($displayableAsString).toString_0(), $this, $this.COMMAND_ACTION)
            $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
            $allbinaryGameCanvasRunnableInterface_l = $this.allbinaryGameCanvasRunnableInterface
            $gameCanvasRunnableInterface = $allbinaryGameCanvasRunnableInterface_l
            if (([JR]::eq($command, $gameCommandsFactory.SHOW_GAME_CANVAS))) {
                if (((-not [JR]::eq($this.getDisplay_0().getCurrent_0(), $gameCanvasRunnableInterface)) -and (-not [JR]::eq($allbinaryGameCanvasRunnableInterface_l.getType_0(), [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE.getType_0())))) {
                    $this.setDisplay_1($gameCanvasRunnableInterface)
                }
                $this.unPauseAppBackground_1($false)
            } elseif (([JR]::eq($command, $gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS))) {
                $menuListener = $displayable_l
                $menuListener.close_0()
                $this.setDisplay_1($gameCanvasRunnableInterface)
                $this.unPauseAppBackground_1($false)
            } elseif (([JR]::eq($command, $gameCommandsFactory.EXIT_COMMAND))) {
                if (([GameMidletEventHandler]::getInstance_0().getEventListenerInterfaceListP_0().size_0() -eq 0)) {
                    $this.exitProgress_1($true)
                }
                [GameMidletEventHandler]::getInstance_0().fireEvent_1([DemoGameMidletEvent]::new().jinit_DemoGameMidletEvent_2($this, [DemoGameMidletStateFactory]::getInstance_0().NONE))
            } elseif (([JR]::eq($command, $gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND))) {
                $this.exitProgress_1($false)
            } elseif (((([JR]::eq($command, $gameCommandsFactory.START_COMMAND)) -or ([JR]::eq($command, $gameCommandsFactory.RESTART_COMMAND))) -or ([JR]::eq($command, $gameCommandsFactory.CONTINUE_COMMAND)))) {
                if (((-not [JR]::eq($this.gameMidletStateFactory.getCurrentGameState_0(), $this.gameStateFactory.PLAYING_GAME_STATE)) -or ([JR]::eq($command, $gameCommandsFactory.RESTART_COMMAND)))) {
                    if ($this.gameStartTimeHelper.isTimeTNT_0()) {
                        if ((([JR]::eq($command, $gameCommandsFactory.START_COMMAND)) -and $this.isDemoLoading_0())) {
                            $this.logUtil.putF_3('Trying to Start Game Before Loading Complete', $this, $this.midletStrings.COMMAND_ACTION)
                        } else {
                            $this.startedBefore = $true
                            $this.createGame_0()
                            $this.gameMidletStateFactory.setCurrentGameState_1($this.gameStateFactory.PLAYING_GAME_STATE)
                        }
                    } else {
                        $this.logUtil.putF_3('Starting Game Too Often', $this, $this.midletStrings.COMMAND_ACTION)
                    }
                } else {
                    $this.logUtil.putF_3('Already in playing state', $this, $this.COMMAND_ACTION)
                }
            } elseif (([JR]::eq($command, $gameCommandsFactory.BUY_COMMAND))) {
                $inApplicationPurchaseFactory = [InApplicationPurchaseFactory]::getInstance_0()
                $list = [LockableFeatureFactory]::getInstance_0().getList_0()
                $lockableFeature = $list.get_1(0)
                if ((($list.size_0() -gt 0) -and (-not $inApplicationPurchaseFactory.isPurchased_1($lockableFeature)))) {
                    $inApplicationPurchaseFactory.purchase_1($lockableFeature)
                } else {
                    [TextNotificationUtil]::getInstance_0().fireSuccess_1('Already Purchased')
                }
            } elseif (([JR]::eq($command, $gameCommandsFactory.QUIT_COMMAND))) {
                if ($this.gameStartTimeHelper.isTimeTNT_0()) {
                    if ([JR]::instanceOf($displayable_l, [HighScoreTextBox])) {
                        $menuListener = $displayable_l
                        $menuListener.close_0()
                    }
                    $this.stopGameCanvasRunnableInterface_0()
                    $this.gameMidletStateFactory.setCurrentGameState_1($this.gameStateFactory.NO_GAME_STATE)
                    $this.setDemo_0()
                }
            } elseif (([JR]::eq($command, $this.myCommandsFactory.RESUME_COMMAND))) {
                $this.unPauseAppBackground_1($false)
            } elseif (([JR]::eq($command, $this.myCommandsFactory.PAUSE_COMMAND))) {
                $this.pauseAppBackground_1($false)
            } elseif (([JR]::eq($command, $this.myCommandsFactory.SET_DISPLAYABLE))) {
                $this.pauseAppBackground_1($false)
                $this.setDisplay_1($displayable_l)
            } elseif (([JR]::eq($command, $gameCommandsFactory.SET_MENU_DISPLAYABLE))) {
                $this.pauseAppBackground_1($false)
                $menuListener = $displayable_l
                $menuListener.open_0()
                $this.setDisplay_1($displayable_l)
            } elseif (([JR]::eq($command, $gameCommandsFactory.START_TRACE))) {
                $this.debugInterface.start_0()
                $gameCanvas = $allbinaryGameCanvasRunnableInterface_l
                $gameCanvas.addCommand_1($gameCommandsFactory.STOP_TRACE)
                $gameCanvas.removeCommand_1($gameCommandsFactory.START_TRACE)
            } elseif (([JR]::eq($command, $gameCommandsFactory.STOP_TRACE))) {
                $this.pauseAppBackground_1($false)
                $this.debugInterface.stop_0()
                $this.unPauseAppBackground_1($false)
                $gameCanvas = $allbinaryGameCanvasRunnableInterface_l
                $gameCanvas.addCommand_1($gameCommandsFactory.START_TRACE)
                $gameCanvas.removeCommand_1($gameCommandsFactory.STOP_TRACE)
            } elseif (([JR]::eq($command, $gameCommandsFactory.DEFAULT_OPTIONS))) {
                $tempDisplayable = $displayable_l
                if ([JR]::instanceOf($tempDisplayable, [GameOptionsForm])) {
                    [GameFeatureFormUtil]::getInstance_0().setDefault_1($tempDisplayable)
                }
            } elseif (([JR]::eq($command, [GameInputMappingInstructionsCanvas]::DISPLAY))) {
                $tempDisplayable = $displayable_l
                if ([JR]::instanceOf($tempDisplayable, [GameInputMappingCanvas])) {
                    $gameInputMappingCanvas = $tempDisplayable
                    $gameInputMappingCanvas.update_0()
                }
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.getInputMappingInstructionsCanvas_0())
            } elseif ([HighScoreCommandsFactory]::getInstance_0().isHighScoreCommand_1($command)) {
                $tempDisplayable = $displayable_l
                if ([JR]::instanceOf($tempDisplayable, [HighScoresCanvas])) {
                    $highScoresCanvas = $tempDisplayable
                    $highScoresCanvas.updateCommand_1($command)
                }
            } elseif (([JR]::eq($command, [HighScoreCommands]::getInstance_0().DISPLAY))) {
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.createHighScoresCanvas_0())
            } elseif (([JR]::eq($command, [GameInputMappingInstructionsCanvas]::CLOSE))) {
                $menuListener = $displayable_l
                $menuListener.close_0()
                $this.commandAction_2([GameInputMappingCanvas]::DISPLAY, [NullCanvas]::NULL_CANVAS)
            } elseif (([JR]::eq($command, [GameInputMappingCanvas]::DISPLAY))) {
                if ([J2MEUtil]::isHTML_0()) {
                    $this.pauseAppBackground_1($false)
                }
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.getInputMappingCanvas_0())
            } elseif (([JR]::eq($command, [GameInputMappingCanvas]::DEFAULT))) {
                $tempDisplayable = $displayable_l
                if ([JR]::instanceOf($tempDisplayable, [GameInputMappingCanvas])) {
                    $gameInputMappingCanvas = $tempDisplayable
                    $gameInputMappingCanvas.setDefault_0()
                }
            } elseif (([JR]::eq($command, [InGameOptionsForm]::DISPLAY))) {
                $this.pauseAppBackground_1($false)
                $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
                $progressCanvas.addNormalPortion_2(50, 'In Game Options')
                $layerManager = $this.createGameLayerManager_0()
                $inGameOptionsFormFactory = [InGameOptionsFormFactory]::getInstance_0()
                $inGameOptionsFormFactory.init_5($this, [InGameFeatures]::new().jinit_InGameFeatures_0(), 'Options In Game', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0())
                $inGameOptionsForm = $inGameOptionsFormFactory.get_0()
                $inGameOptionsForm.setItemStateListener_1($allbinaryGameCanvasRunnableInterface_l)
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $inGameOptionsForm)
            } elseif (([JR]::eq($command, [InGameOptionsForm]::DEFAULT))) {
                $inGameOptionsForm = [InGameOptionsFormFactory]::getInstance_0().get_0()
                [GameFeatureFormUtil]::getInstance_0().setDefault_1($inGameOptionsForm)
            } elseif (([JR]::eq($command, $gameCommandsFactory.DISPLAY_OPTIONS))) {
                [AllBinaryMediaManager]::setMuted_1($true)
                $this.stopAll_0()
                $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
                $this.isFullScreen = $this.features.isFeature_1($mainFeatureFactory.FULL_SCREEN)
                [ResizableListenerHandler]::getInstance_0().fireEvent_1($true)
                $this.setResized_1($false)
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.getGameOptionsForm_0())
            } elseif (([JR]::eq($command, $gameCommandsFactory.CLOSE_OPTIONS))) {
                [ResizableListenerHandler]::getInstance_0().fireEvent_1($false)
                $this.commandAction_2($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, $displayable_l)
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Close isFullScreen/change: ')
                $stringBuffer.appendboolean_1($this.isFullScreen)
                $stringBuffer.appendboolean_1($this.fullScreenUtil.isScreenChange_1($this.isFullScreen))
                $stringBuffer.append_1(' isResized: ')
                $stringBuffer.appendboolean_1($this.isResized_0())
                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $this.COMMAND_ACTION)
                if (($this.isResized_0() -or $this.fullScreenUtil.isScreenChange_1($this.isFullScreen))) {
                    $this.updateFullScreen_0()
                }
                [AllBinaryMediaManager]::setMuted_1($false)
            } elseif (([JR]::eq($command, $gameCommandsFactory.DISPLAY_LOAD_FORM))) {
                $this.pauseAppBackground_1($false)
                $keyValuePersistance = [GamePersistanceSingleton]::getInstance_0()
                $keyValuePersistance.clear_0()
                $keyValuePersistance.loadAll_1($this.abeClientInformation)
                if (([JR]::eq($this.getLoadGameForm_0(), [CommandForm]::getNullCommandForm_0()))) {
                    $layerManager = $this.createGameLayerManager_0()
                    $this.setLoadGameForm_1([LoadGameForm]::new().jinit_LoadGameForm_4($this, 'Load Game', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0()))
                } else {
                    $this.getLoadGameForm_0().update_0()
                }
                $this.commandAction_2($gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.getLoadGameForm_0())
            } elseif (([JR]::eq($command, $gameCommandsFactory.LOAD_FILE))) {
                $loadGameForm_l = $this.getLoadGameForm_0()
                $index = $loadGameForm_l.getSelectedId_0()
                if (($index -ne [JR]::i32(-1))) {
                    $keyValuePersistance = [GamePersistanceSingleton]::getInstance_0()
                    $this.setStartStateHashtable_1($keyValuePersistance.get_1($index))
                    $menuListener = $this.getLoadGameForm_0()
                    $menuListener.close_0()
                    [PreLogUtil]::put_3([BasicMotionGesturesHandler]::getInstance_0().toString_0(), $this, $this.COMMAND_ACTION)
                    $this.commandAction_2($gameCommandsFactory.START_COMMAND, [NullCanvas]::NULL_CANVAS)
                    [PreLogUtil]::put_3([BasicMotionGesturesHandler]::getInstance_0().toString_0(), $this, $this.COMMAND_ACTION)
                }
            } elseif (([JR]::eq($command, $gameCommandsFactory.DELETE_FILE))) {
                $loadGameForm_l = $this.getLoadGameForm_0()
                $index = $loadGameForm_l.getSelectedText_0()
                if (($index -ne [JR]::i32(-1))) {
                    $keyValuePersistance = [GamePersistanceSingleton]::getInstance_0()
                    $keyValuePersistance.delete_2($this.abeClientInformation, $index)
                    $keyValuePersistance.clear_0()
                    $keyValuePersistance.loadAllSize_2($this.abeClientInformation, 1)
                    $this.getLoadGameForm_0().update_0()
                }
            } elseif (([JR]::eq($command, $gameCommandsFactory.SAVE))) {
                $keyValuePersistance = [GamePersistanceSingleton]::getInstance_0()
                $this.pauseAppBackground_1($false)
                $keyValuePersistance.save_2($this.abeClientInformation, $this.getCurrentStateHashtable_0())
                $this.unPauseAppBackground_1($false)
            } elseif (([JR]::eq($command, [HighScoreUtil]::SUBMIT_TEXTBOX_COMMAND))) {
                $this.logUtil.putF_3('Submitted Score', $this, $this.COMMAND_ACTION)
                if ([JR]::instanceOf($displayable_l, [HighScoreTextBox])) {
                    $highScoreTextBox = $displayable_l
                    $highScoreTextBox.submitted = $true
                }
                $allbinaryGameCanvasRunnableInterface_l.setHighScoreSubmitted_1($true)
                $this.commandAction_2($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, $displayable_l)
            } elseif (([JR]::eq($command, $gameCommandsFactory.DISPLAY_ABOUT))) {
                $this.aboutCommandProcessor.process_3($this, $gameCommandsFactory.SET_MENU_DISPLAYABLE, $this.getAboutCanvas_0())
            } elseif (([JR]::eq($command, $gameCommandsFactory.OPEN_WEB_URL))) {
                $this.webCommandProcessor.process_3($this, $gameCommandsFactory.OPEN_WEB_URL, [NullCanvas]::NULL_CANVAS)
            } elseif (([JR]::eq($command, $gameCommandsFactory.TOGGLE_KEYBOARD))) {
                $virtualKeyboardEventHandler = [VirtualKeyboardEventHandler]::getInstance_0()
                $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.SHOW_EVENT)
            } elseif (($this.tsUtil.compareTo_2($command.getLabel_0(), $gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel_0()) -eq 0)) {
                $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
                $isFullScreen_l = $this.features.isFeature_1($mainFeatureFactory.FULL_SCREEN)
                if ($isFullScreen_l) {
                    $this.features.removeDefault_1($mainFeatureFactory.FULL_SCREEN)
                } else {
                    $this.features.addDefault_1($mainFeatureFactory.FULL_SCREEN)
                }
                $this.updateFullScreen_0()
            }
        } catch {
            $jcaughtN104687 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN104687, [Exception])) {
                $e = $jcaughtN104687
            $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.EXCEPTION_LABEL).append_1($command.getLabel_0()).toString_0(), $this, $this.midletStrings.COMMAND_ACTION, $e)
            if ((-not [JR]::eq($command, [GameCommandsFactory]::getInstance_0().EXIT_COMMAND))) {
                $this.exitProgress_1($false)
            }
            } else {
                throw $jcaughtN104687
            }
        }
    }
    [void] updateFullScreen_0() {
        $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
        $isFullScreen_l = $this.features.isFeature_1($mainFeatureFactory.FULL_SCREEN)
        $displayable_l = $this.getDisplay_0().getCurrent_0()
        if ([JR]::instanceOf($displayable_l, [Canvas])) {
            $canvas = $displayable_l
            $canvas.setFullScreenMode_1($isFullScreen_l)
        }
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [object] getInputMappingInstructionsCanvas_0() {
        return [GameInputMappingInstructionsCanvas]::new().jinit_GameInputMappingInstructionsCanvas_2($this, $this.createGameLayerManager_0())
        return $null
    }
    [object] getInputMappingCanvas_0() {
        return [GameInputMappingCanvas]::new().jinit_GameInputMappingCanvas_4($this.abeClientInformation, $this, $this.createGameLayerManager_0(), $this.getHelpPaintable_0())
        return $null
    }
    [object] getAboutCanvas_0() {
        return [BasicPaintablesCanvas]::new().jinit_BasicPaintablesCanvas_4($this, [CanvasStrings]::getInstance_0().ABOUT, $this.createGameLayerManager_0(), [AboutPaintableFactory]::getInstance_0().paintableArray)
        return $null
    }
    [object] getHelpPaintable_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] createHighScoresCanvas_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [void] startGameCanvasRunnableInterface_0() {
        $threadFactoryUtil = [ThreadFactoryUtil]::getInstance_0()
        $this.thread = $threadFactoryUtil.getInstanceGameCanvasRunnable_1($this.allbinaryGameCanvasRunnableInterface)
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Thread Priority: ').appendint_1($this.thread.getPriority_0()).toString_0(), $this, 'startGameCanvasRunnableInterface')
        $this.allbinaryGameCanvasRunnableInterface.setThread_1($this.thread)
        $threadFactoryUtil.start_1($this.thread)
    }
    [void] stopGameCanvasRunnableInterface_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        [GameNotificationEventHandler]::getInstance_0().removeAllListeners_0()
        [ColorChangeEventHandler]::getInstance_0().removeAllListeners_0()
        [GameEventHandlerUtil]::removeAllListeners_0()
        $gameCanvasRunnableInterface = $this.allbinaryGameCanvasRunnableInterface
        if ((-not [JR]::eq($gameCanvasRunnableInterface, [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE))) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Set Running False: ').append_1($gameCanvasRunnableInterface.toString_0()).toString_0(), $this, $this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
            $gameCanvasRunnableInterface.setRunning_1($false)
        } else {
            $this.logUtil.putF_3('StopGame - Could Not Stop', $this, $this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        }
        [ThreadUtil]::getInstance_0().join_1($this.thread)
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        if ($this.features.isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ALL)) {
            $progressCanvas.addNormalPortion_2(50, 'Stopped Game Runnable')
        } else {
            $progressCanvas.addNormalPortion_2(50, 'Stopped Main Runnable')
        }
        $this.logUtil.putF_3($this.commonStrings.END, $this, $this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    }
    [object] getGameCanvasRunnableInterface_0() {
        return $this.allbinaryGameCanvasRunnableInterface
        return $null
    }
    [void] setGameCanvasRunnableInterface_1($gameCanvasRunnableInterface) {
        $this.allbinaryGameCanvasRunnableInterface = $gameCanvasRunnableInterface
    }
    [object] createGameLayerManager_0() {
        $gameInfo = [GameInfo]::new().jinit_GameInfo_5([GameTypeFactory]::getInstance_0().SINGLE_PLAYER, [GameMode]::SERVER, [PlayerTypesFactory]::getInstance_0().PLAYER_TYPE_ONE, 1, 1)
        return [AllBinaryGameLayerManager]::new().jinit_AllBinaryGameLayerManager_3($this.basicColorFactory.BLACK, $this.basicColorFactory.WHITE, $gameInfo)
        return $null
    }
    [object] getGameOptionsForm_0() {
        $layerManager = $this.createGameLayerManager_0()
        return [GameOptionsFormFactory]::getInstance_0().init_4($this, 'Game Options', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0())
        return $null
    }
    [void] save_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.SAVE)
        $hashtable_l = $this.getCurrentStateHashtable_0()
        [GamePersistanceSingleton]::getInstance_0().save_2($this.abeClientInformation, $hashtable_l)
    }
    [object] getCurrentStateHashtable_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getCurrentStateHashtable')
        $hashtable_l = [StdUtil]::getInstance_0().createHashtable_0()
        if ((-not [JR]::eq($this.allbinaryGameCanvasRunnableInterface, [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE))) {
            $currentHashtable = $this.allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable_0()
            $enumeration = $currentHashtable.keys_0()
            $key = $null
            while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
                $key = $this.enumerationUtil.nextElement_1($enumeration)
                $hashtable_l.put_2($key, $currentHashtable.get_1($key))
            }
        }
        return $hashtable_l
        return $null
    }
    [void] setLoadGameForm_1($loadGameForm_l) {
        $this.loadGameForm = $loadGameForm_l
    }
    [object] getLoadGameForm_0() {
        return $this.loadGameForm
        return $null
    }
    [void] setResized_1($resized_l) {
        $this.resized = $resized_l
    }
    [object] isResized_0() {
        return $this.resized
        return $null
    }
    [object] isDemoLoading_0() {
        if ($this.startedBefore) {
            return $false
        }
        $displayable_l = $this.getDisplay_0().getCurrent_0()
        if ([JR]::instanceOf($displayable_l, [DemoCanvas])) {
            $demoCanvas = $displayable_l
            if ($demoCanvas.isDemoLoading_0()) {
                return $true
            }
        }
        return $false
        return $null
    }
}


