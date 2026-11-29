# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class ProgressCanvas : RunnableCanvas {
    static [string] $jinterfaces = ' PaintableInterface UpdateMyFontInterface '
    [object] $hasPainted = $false
    [object] $backgroundBasicColor = $null
    [object] $GAUGE_PAINTABLE = $null
    [object] $maxValue = 0.0
    [object] $gauge = $null
    [object] $TEXT_4 = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $allbinaryMidlet = $null
    [object] $value = 0.0
    [object] $text_0 = $null
    [object] $background = $false
    [object] $paintable = $null
    [object] $inProgress = $false
    [object] $IN_GAME_PROCESSOR = $null
    [object] $inGameProcessor = $null
    [object] $progressEndListener = $null
    [object] $backgroundLabel = $null
    [object] $START_BACKGROUND = $null
    [object] $ADD_PORTION = $null
    [object] $ADD_EARLY_PORTION = $null

    [void] initFields_ProgressCanvas() {
        $this.GAUGE_PAINTABLE = [ProgressPaintable]::new().jinit_ProgressPaintable_1($this)
        $this.maxValue = [JR]::f32(100.0)
        $this.TEXT_4 = $this.commonStrings.LOADING
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.allbinaryMidlet = [AllBinaryMidlet]::getNullInstance_0()
        $this.text_0 = $this.TEXT_4
        $this.background = $true
        $this.paintable = $this.GAUGE_PAINTABLE
        $this.inProgress = $false
        $this.IN_GAME_PROCESSOR = [ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1]::new().jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0()
        $this.inGameProcessor = [Processor]::getInstance_0()
        $this.progressEndListener = [ProgressEndListener]::instance
        $this.backgroundLabel = 'Background AI Game Loading...'
        $this.START_BACKGROUND = 'startBackground'
        $this.ADD_PORTION = 'addPortion'
        $this.ADD_EARLY_PORTION = 'addEarlyPortion'
    }
    [object] jinit_ProgressCanvas_3($title_l, $backgroundBasicColor_l, $foregroundBasicColor) {
        $this.jinit_RunnableCanvas_3([NullCommandListener]::NULL_COMMAND_LISTENER, [CanvasStrings]::getInstance_0().EMPTY_CHILD_NAME_LIST, $false)
        $this.initFields_ProgressCanvas()
        $this.backgroundBasicColor = $backgroundBasicColor_l
        $this.gauge = [ABCustomGaugeItem]::new().jinit_ABCustomGaugeItem_5([StringUtil]::getInstance_0().EMPTY_STRING, [JR]::d2i($this.maxValue), 0, $backgroundBasicColor_l, $foregroundBasicColor)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.gauge.setHeight_1([JR]::i32($font.getHeight_0() + 2))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] init_1($gameMidlet) {
        $this.allbinaryMidlet = $gameMidlet
    }
    [void] update_1($graphics) {
    }
    [void] initCommands_1($cmdListener) {
    }
    [object] getMaxValue_0() {
        return $this.maxValue
        return $null
    }
    [void] start_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.START_METHOD_NAME)
        $this.setBackground_1($true)
        $this.gauge.setHeight_1(30)
        $this.gauge.setLabel_1($this.commonStrings.PLEASE_WAIT)
        $this.setText_1($this.TEXT_4)
        $this.setValue_1(0)
        $this.inGameProcessor = [Processor]::getInstance_0()
        $this.paintable = $this.GAUGE_PAINTABLE
        $this.inProgress = $true
    }
    [void] startBackground_1($background_l) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.START_BACKGROUND)
        $this.setBackground_1($background_l)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.gauge.setLabel_1($this.backgroundLabel)
        $this.setText_1($this.TEXT_4)
        $this.setValue_1(0)
        $this.inGameProcessor = [Processor]::getInstance_0()
        $this.paintable = $this.GAUGE_PAINTABLE
    }
    [void] endActual_0() {
        $this.allbinaryMidlet.commandAction_2([GameCommandsFactory]::getInstance_0().SHOW_GAME_CANVAS, [NullCanvas]::NULL_CANVAS)
        $this.inProgress = $false
        $this.inGame_0()
    }
    [void] inGame_0() {
        $this.progressEndListener.onEndEvent_0()
        $this.inGameProcessor = $this.IN_GAME_PROCESSOR
    }
    [void] end_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.END_METHOD_NAME)
        $this.gauge.setValue_1($this.getMaxValue_0())
        $this.endActual_0()
        $this.paintable = [NullPaintable]::getInstance_0()
    }
    [void] endFromInitialLazyLoadingComplete_0() {
        $this.progressEndListener.onEndEvent_0()
        $this.gauge.setValue_1($this.getMaxValue_0())
        $this.inGameProcessor = $this.IN_GAME_PROCESSOR
    }
    [object] isInGame_0() {
        if (([JR]::eq($this.inGameProcessor, $this.IN_GAME_PROCESSOR))) {
            return $true
        }
        return $false
        return $null
    }
    [void] endIfPaintedSinceStart_0() {
    }
    [void] addEarlyPortion_3($value_l, $text_l, $index) {
        $this.setText_1([StringMaker]::new().jinit_StringMaker_0().append_1($text_l).append_1([SmallIntegerSingletonFactory]::getInstance_0().getAt_1($index).toString_0()).toString_0())
        $this.gauge.setValue_1(($this.gauge.getValue_0() + [JR]::f32($this.getMaxValue_0() / [JR]::f32($value_l))))
    }
    [void] addPortion_3($value_l, $text_l, $index) {
        $this.setText_1([StringMaker]::new().jinit_StringMaker_0().append_1($text_l).append_1([SmallIntegerSingletonFactory]::getInstance_0().getAt_1($index).toString_0()).toString_0())
        [PreLogUtil]::put_3($this.text_0, $this, $this.ADD_PORTION)
        $this.gauge.setValue_1(($this.gauge.getValue_0() + [JR]::f32($this.getMaxValue_0() / [JR]::f32($value_l))))
    }
    [void] addNormalPortion_2($value_l, $text_l) {
        if ((-not [JR]::eq($this.text_0, $text_l))) {
            [PreLogUtil]::put_3($text_l, $this, $this.ADD_PORTION)
        }
        $this.setText_1($text_l)
        $this.gauge.setValue_1(($this.gauge.getValue_0() + [JR]::f32($this.getMaxValue_0() / [JR]::f32($value_l))))
    }
    [void] setValue_1($value_l) {
        $this.value = [JR]::f32($value_l)
        $this.gauge.setValue_1([JR]::f32($value_l))
    }
    [void] paint_1($graphics) {
        $this.paintable.paint_1($graphics)
    }
    [void] paint2_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.setColor_1($this.backgroundBasicColor.intValue_0())
        $graphics.fillRect_4(0, 0, $this.displayInfo.getLastWidth_0(), $this.displayInfo.getLastHeight_0())
        $this.gauge.paintXY_3($graphics, 0, 0)
        $this.hasPainted = $true
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [void] setText_1($text_l) {
        $this.text_0 = $text_l
    }
    [object] getText_0() {
        return $this.text_0
        return $null
    }
    [void] setBackground_1($background_l) {
        $this.background = $background_l
    }
    [object] isBackground_0() {
        return $this.background
        return $null
    }
}

class ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 : Processor {
    [object] $pathFindingThreadPool = $null

    [void] initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1() {
    }
        [object] jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0() {
            $this.jinit_Processor_0()
            $this.initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1()
            $this.pathFindingThreadPool = [PathFindingThreadPool]::getInstance_0()
            return $this
        }
        [void] process_0() {
            $this.pathFindingThreadPool.runAPriorityTask_0()
        }
}


