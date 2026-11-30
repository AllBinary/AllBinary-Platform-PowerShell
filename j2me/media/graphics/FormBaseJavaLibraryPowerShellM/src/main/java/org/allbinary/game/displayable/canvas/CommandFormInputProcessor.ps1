# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class CommandFormInputProcessor : BasicMenuInputProcessor {
    [object] $MOTION_GESTURE_SOURCE_ID = 0
    [object] $CLICK_DELAY = 0
    [object] $clickTimeHelper = $null
    [object] $DOUBLE_CLICK_DELAY = 0
    [object] $doubleClickTimeHelper = $null
    [object] $isSingleKeyProcessing = $false
    [object] $form = $null
    [object] $hasPressed = $false
    [object] $PROCESS_COMMAND = $null
    [object] $NAME_LABEL = $null

    [void] initFields_CommandFormInputProcessor() {
        $this.MOTION_GESTURE_SOURCE_ID = [GameKeyEventFactory]::getInstance_0().MOTION_GESTURE_SOURCE_ID
        $this.CLICK_DELAY = 150
        $this.clickTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1($this.CLICK_DELAY)
        $this.DOUBLE_CLICK_DELAY = 1200
        $this.doubleClickTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1($this.DOUBLE_CLICK_DELAY)
        $this.isSingleKeyProcessing = [InputFeatureFactory]::getInstance_0().isSingleKeyProcessing_0()
        $this.hasPressed = $false
        $this.PROCESS_COMMAND = 'processCommand'
        $this.NAME_LABEL = ' ScrollSelectionForm: '
    }
    [object] jinit_CommandFormInputProcessor_4($gameKeyEventList_l, $playerInputId_l, $gameCanvas, $form_l) {
        $this.jinit_BasicMenuInputProcessor_3($gameKeyEventList_l, $playerInputId_l, $gameCanvas)
        $this.initFields_CommandFormInputProcessor()
        $this.form = $form_l
        return $this
    }
    [object] processInput_1($key) {
        if ((((([JR]::eq($key, [Canvas]::LEFT)) -or ([JR]::eq($key, [Canvas]::RIGHT))) -or ([JR]::eq($key, [Canvas]::UP))) -or ([JR]::eq($key, [Canvas]::DOWN)))) {
            [PrimaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
            $this.form.processInputKey_1($key)
            return 1
        } elseif (($key -eq [Canvas]::FIRE)) {
            [PrimaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
            return $this.processCommand_0()
        }
        return 0
        return $null
    }
    [object] processCommand_0() {
        $commandCurrentSelectionForm = $this.form
        $command = $commandCurrentSelectionForm.getSelectedCommand_0()
        $this.logUtil.putF_3($command.toString_0(), $this, $this.PROCESS_COMMAND)
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        if ((([SWTUtil]::isSWT -and $features.isFeature_1($openGLFeatureFactory.OPENGL)) -and (-not [JR]::eq($command, [GameCommandsFactory]::getInstance_0().EXIT_COMMAND)))) {
            [CommandRunnable]::new().jinit_CommandRunnable_2($this, $command).run_0()
        } else {
            [PrimaryThreadPool]::getInstance_0().runTask_1([CommandRunnable]::new().jinit_CommandRunnable_2($this, $command))
        }
        if (([JR]::eq($command, [GameCommandsFactory]::getInstance_0().QUIT_COMMAND))) {
            return [JR]::i32(-1)
        } else {
            return 1
        }
        return $null
    }
    [object] processInputList_0() {
        try {
            $motionInputsIndex = $this.processMotionInputs_0()
            $list = $this.getGameKeyEventList_0()
            $size = $list.size_0()
            $key = 0
            $gameKeyEvent = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameKeyEvent = $list.objectArray[$index]
                $key = $gameKeyEvent.getKey_0()
                if (($gameKeyEvent.getSourceId_0() -ne $this.MOTION_GESTURE_SOURCE_ID)) {
                    if (($this.processInput_1($key) -eq 1)) {
                        break
                    }
                }
            }
            $this.clear_0()
            if ((($size -gt 0) -or ($motionInputsIndex -ge 0))) {
                return 1
            } else {
                return [JR]::i32(-1)
            }
        } catch {
            $jcaughtN74737 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74737, [Exception])) {
                $e = $jcaughtN74737
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.PROCESS_INPUT, $e)
            return [JR]::i32(-1)
            } else {
                throw $jcaughtN74737
            }
        }
        return $null
    }
    [object] processMotionInputs_0() {
        $lastIndex = [JR]::i32($this.motionGestureEventList.size_0() - 1)
        if (($lastIndex -ge 0)) {
            $motionGestureEvent = $this.motionGestureEventList.objectArray[$lastIndex]
            $this.processMotionInput_1($motionGestureEvent)
        }
        $this.motionGestureEventList.clear_0()
        return $lastIndex
        return $null
    }
    [void] processMotionInput_1($motionGestureEvent) {
        $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
        $motionGestureInput = $motionGestureEvent.getMotionGesture_0()
        if (([JR]::eq($motionGestureInput, $touchMotionGestureFactory.RELEASED))) {
            $point = $motionGestureEvent.getCurrentPoint_0()
            if ($this.form.isInForm_1($point)) {
                $index = $this.form.getSelectedIndexForPoint_1($point)
                if (($index -ne [JR]::i32(-1))) {
                    [PrimaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
                    if (($index -eq $this.form.getSelectedIndex_0())) {
                        if ($this.clickTimeHelper.isTimeTNT_0()) {
                            $this.processCommand_0()
                        }
                    } else {
                        $this.form.setSelectedIndex_1($index)
                    }
                } else {
                }
            }
            if ($this.hasPressed) {
                if ((-not $this.doubleClickTimeHelper.isTimeTNT_0())) {
                    $this.logUtil.putF_3('Double Press', $this, $this.gameInputStrings.PROCESS_MOTION_INPUT)
                    $this.processCommand_0()
                }
                $this.doubleClickTimeHelper.delay = $this.DOUBLE_CLICK_DELAY
                $this.doubleClickTimeHelper.setStartTimeTNT_0()
            }
            $this.hasPressed = $false
        } elseif (([JR]::eq($motionGestureInput, $touchMotionGestureFactory.PRESSED))) {
            $this.doubleClickTimeHelper.delay = 0
            $this.hasPressed = $true
        }
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([BasicMenuInputProcessor]$this).toString_0()).append_1($this.NAME_LABEL).append_1($this.form.toString_0()).toString_0()
        return $null
    }
}


