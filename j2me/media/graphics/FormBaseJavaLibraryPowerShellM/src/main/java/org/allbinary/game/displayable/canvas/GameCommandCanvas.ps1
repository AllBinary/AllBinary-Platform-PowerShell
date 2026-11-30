# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCommandCanvas : MyCanvas {
    static [string] $jinterfaces = ' MenuListener DisplayChangeEventListener UpdateMyFontInterface '
    [object] $repaintProcessor = $null
    [object] $gameInputStrings = $null
    [object] $foregroundBasicColor = $null
    [object] $backgroundBasicColor = $null
    [object] $inputToGameKeyMapping = $null
    [object] $gameKeyFactory = $null
    [object] $gameKeyEventFactory = $null
    [object] $downGameKeyEventHandler = $null
    [object] $upGameKeyEventHandler = $null
    [object] $repaintBehavior = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $foregroundColor = 0
    [object] $backgroundColor = 0
    [object] $menuInputProcessor = $null
    [object] $menuPaintable = $null
    [object] $menuForm = $null
    [object] $isSingleKeyRepeatableProcessing = $false
    [object] $fontHeight = 0
    static [object] $id = 0

    [void] initFields_GameCommandCanvas() {
        $this.repaintProcessor = [ScreenRepaintProcessorFactory]::getInstance_0().create_1($this)
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.inputToGameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        $this.gameKeyFactory = [GameKeyFactory]::getInstance_0()
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.downGameKeyEventHandler = [DownGameKeyEventHandler]::getInstance_0()
        $this.upGameKeyEventHandler = [UpGameKeyEventHandler]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.menuInputProcessor = [NoMenuInputProcessor]::getInstance_0()
        $this.menuPaintable = [NullPaintable]::getInstance_0()
        $this.menuForm = [PaintableForm]::getNullPaintableForm_0()
        $this.isSingleKeyRepeatableProcessing = [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS)
        $this.fontHeight = 0
    }
    [object] jinit_GameCommandCanvas_4($cmdListener, $name_l, $backgroundBasicColor_l, $foregroundBasicColor_l) {
        $this.jinit_MyCanvas_2($name_l, [CanvasStrings]::getInstance_0().EMPTY_CHILD_NAME_LIST)
        $this.initFields_GameCommandCanvas()
        $this.repaintBehavior = [RepaintBehavior]::getInstance_0()
        $this.foregroundBasicColor = $foregroundBasicColor_l
        $this.backgroundBasicColor = $backgroundBasicColor_l
        $this.foregroundColor = $this.foregroundBasicColor.intValue_0()
        $this.backgroundColor = $this.backgroundBasicColor.intValue_0()
        $this.initCommands_1($cmdListener)
        if ((-not [JR]::eq($cmdListener, [NullCommandListener]::NULL_COMMAND_LISTENER))) {
            try {
                $this.initMenu_0()
                $this.repaintProcessor.process_0()
            } catch {
                $jcaughtN76319 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76319, [Exception])) {
                    $e = $jcaughtN76319
                throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
                } else {
                    throw $jcaughtN76319
                }
            }
        }
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        try {
            $font = $graphics.getFont_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1($this.canvasStrings.FD_WIDTH).appendint_1([MyFontProcessor]::defaultCharWidth_1($font)).append_1($this.canvasStrings.FD_HEIGHT).appendint_1($font.getHeight_0()).toString_0(), $this, $this.canvasStrings.UPDATE_MEASUREMENT)
            $this.fontHeight = $font.getHeight_0()
            $rectangle = $this.createRectangle_1($this.menuForm.size_0())
            $this.menuForm.init_2($rectangle, [FormTypeFactory]::getInstance_0().VERTICAL_CENTER_FORM)
            $this.update_0()
        } catch {
            $jcaughtN76539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76539, [Exception])) {
                $e = $jcaughtN76539
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN76539
            }
        }
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1([DisplayInfoSingleton]::getInstance_0().toString_0()).toString_0(), $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
        $this.setCommandListener_1($cmdListener)
    }
    [void] initMenu_0() {
        $form = $this.createForm_0()
        $this.menuForm = $form
        if ((-not [JR]::eq($form, [ScrollSelectionFormNoneFactory]::getInstance_0()))) {
            $this.setMenuInputProcessor_1([ImmediateCommandFormInputProcessor]::new().jinit_ImmediateCommandFormInputProcessor_4([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1), $this, $form))
            $this.menuPaintable = [FormPaintable]::new().jinit_FormPaintable_1($form)
        }
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [object] createForm_0() {
        $items = [CommandTextItemArrayFactory]::new().jinit_CommandTextItemArrayFactory_1([AllCommandsVisitor]::new().jinit_AllCommandsVisitor_0()).getInstance_3($this.getCommandStack_0(), $this.backgroundBasicColor, $this.foregroundBasicColor)
        $rectangle = $this.createRectangle_1($items.Length)
        return [CommandCurrentSelectionFormFactory]::getInstance_8([StringUtil]::getInstance_0().EMPTY_STRING, $items, $rectangle, [FormTypeFactory]::getInstance_0().VERTICAL_CENTER_FORM, 15, $false, $this.backgroundBasicColor, $this.foregroundBasicColor)
        return $null
    }
    [object] createRectangle_1($size) {
        $height_l = [JR]::imul($size, $this.fontHeight)
        $startY = [JR]::i32(([JR]::idiv([JR]::imul($this.displayInfo.getLastHeight_0(), 2), 3)) - $height_l)
        $pointFactory = [PointFactory]::getInstance_0()
        $rectangle = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2(30, $startY), [JR]::i32($this.displayInfo.getLastWidth_0() - 30), $startY)
        return $rectangle
        return $null
    }
    [void] open_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'open')
        [BasicMotionGesturesHandler]::getInstance_0().addListenerInterface_1($this.getMenuInputProcessor_0())
        [GameKeyEventHandler]::getInstance_0().addListener_1($this.getMenuInputProcessor_0())
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
    }
    [void] close_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CLOSE)
        [BasicMotionGesturesHandler]::getInstance_0().removeListener_1($this.getMenuInputProcessor_0())
        [GameKeyEventHandler]::getInstance_0().removeListener_1($this.getMenuInputProcessor_0())
        [DisplayChangeEventHandler]::getInstance_0().removeListener_1($this)
    }
    [void] update_0() {
        $this.repaintProcessor.process_0()
    }
    [object] getSourceId_0() {
        return [GameCommandCanvas]::id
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
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.KEY_PRESSED)
        $this.addGameKeyEvent_3($keyCode, 0, $false)
    }
    [void] keyReleasedByDevice_2($keyCode, $deviceId) {
        $this.removeGameKeyEvent_3($keyCode, $deviceId, $false)
    }
    [void] keyRepeatedByDevice_2($keyCode, $deviceId) {
        if ($this.isSingleKeyRepeatableProcessing) {
            $this.addGameKeyEvent_3($keyCode, $deviceId, $true)
        }
    }
    [void] addGameKeyEvent_3($keyCode, $deviceId, $repeated) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.gameKeyFactory.NONE))) {
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this, $gameKey)
                $this.downGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.ADD_KEY_EVENT)
            }
        } catch {
            $jcaughtN80006 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80006, [Exception])) {
                $e = $jcaughtN80006
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN80006
            }
        }
    }
    [void] removeGameKeyEvent_3($keyCode, $deviceId, $repeated) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.gameKeyFactory.NONE))) {
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this, $gameKey)
                $this.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.REMOVE_KEY_EVENT)
            }
        } catch {
            $jcaughtN80596 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80596, [Exception])) {
                $e = $jcaughtN80596
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.REMOVE_KEY_EVENT, $e)
            } else {
                throw $jcaughtN80596
            }
        }
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $this.menuPaintable.paint_1($graphics)
        $this.repaintBehavior.repaint_1($this)
    }
    [void] setMenuInputProcessor_1($menuInputProcessor_l) {
        $this.menuInputProcessor = $menuInputProcessor_l
    }
    [object] getMenuInputProcessor_0() {
        return $this.menuInputProcessor
        return $null
    }
}


