# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameInputMappingCanvas : GameCommandCanvas {
    static [string] $jinterfaces = ' InputMappingInterface '
    [object] $paintable = $null
    [object] $helpPaintable = $null
    [object] $colorFillPaintable = $null
    [object] $inputMapping = $null
    [object] $NONE = $null
    [object] $abeClientInformation = $null
    [object] $selectedGameKey = $null
    [object] $selectedInput = $null
    [object] $inputFactory = $null
    static [object] $NAME = 'GameInputMappingCanvas'
    static [object] $DISPLAY = $null
    static [object] $DEFAULT = $null

    static GameInputMappingCanvas() {
        [GameInputMappingCanvas]::DISPLAY = [JCommand]::new().jinit_JCommand_4('Controls', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
        [GameInputMappingCanvas]::DEFAULT = [JCommand]::new().jinit_JCommand_4('Default', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
    }

    [void] initFields_GameInputMappingCanvas() {
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
        $this.selectedGameKey = $this.NONE
        $this.selectedInput = $this.NONE
        $this.inputFactory = [InputFactory]::getInstance_0()
    }
    [object] jinit_GameInputMappingCanvas_4($abeClientInformation_l, $commandListener_l, $allBinaryGameLayerManager, $helpPaintable_l) {
        $this.jinit_GameCommandCanvas_4($commandListener_l, [GameInputMappingCanvas]::NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.initFields_GameInputMappingCanvas()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        if (([JR]::isNull($helpPaintable_l))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Help Paintable Exception'))
        }
        $this.abeClientInformation = $abeClientInformation_l
        $this.helpPaintable = $helpPaintable_l
        $this.inputMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0()
        $this.paintable = [ProcessPaintable]::new().jinit_ProcessPaintable_0()
        $this.colorFillPaintable = [ColorFillPaintableFactory]::getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), $false)
        return $this
    }
    [void] close_0() {
        ([GameCommandCanvas]$this).close_0()
        $this.paintable.process_0()
        $this.selectedGameKey = $this.NONE
        $this.selectedInput = $this.NONE
        $this.update_0()
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
        $this.addCommand_1([GameInputMappingCanvas]::DEFAULT)
        $this.addCommand_1([GameInputMappingInstructionsCanvas]::DISPLAY)
        $this.setCommandListener_1($cmdListener)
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
        $this.addGameKey_2($keyCode, $false)
        ([GameCommandCanvas]$this).keyPressedByDevice_2($keyCode, 0)
    }
    [void] addGameKey_2($keyCode, $repeated) {
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Raw Device Key Code: ').append_1([JInteger]::toHexString_1($keyCode)).toString_0(), $this, $this.gameInputStrings.ADD_KEY_EVENT)
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this, $keyCode)
            $input_ = $this.inputFactory.getInstanceById_1($keyCode)
            $this.processInputMapping_2($gameKey, $input_)
        } catch {
            $jcaughtN77142 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77142, [Exception])) {
                $e = $jcaughtN77142
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN77142
            }
        }
    }
    [void] processInputMapping_2($gameKey, $input_) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Start Passed GameKey: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($gameKey))
        $stringBuffer.append_1(' Input: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($input_))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.PROCESS)
        if ((-not [JR]::eq($this.selectedGameKey, $this.NONE))) {
            $this.gameActionCrud_2($gameKey, $input_)
        } else {
            $this.setSelectedAction_1($gameKey)
        }
    }
    [void] setSelectedAction_1($gameKey) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Selected GameKey: ').append_1($this.stringUtil.toString_1($gameKey)).toString_0(), $this, 'setSelectedAction')
        $this.selectedGameKey = $gameKey
        $this.selectedInput = $this.NONE
        $this.helpPaintable.update_2($this.selectedGameKey, $this.selectedInput)
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [void] gameActionCrud_2($gameKey, $input_) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Start GameKey: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedGameKey))
        $stringBuffer.append_1(' Input: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedInput))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'gameActionCrud')
        if (([JR]::eq($this.selectedInput, $this.NONE))) {
            $list = $this.inputMapping.getInputMapping_0().getMappedInput_1($this.selectedGameKey)
            $isInputAlreadyMappedToSelectedAction = $list.contains_1($input_)
            if ($isInputAlreadyMappedToSelectedAction) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Already Mapped Input: ').append_1($this.stringUtil.toString_1($input_)).toString_0(), $this, 'gameActionCrud')
                $this.selectedInput = $input_
                $this.helpPaintable.update_2($this.selectedGameKey, $this.selectedInput)
                $this.repaintBehavior.onChangeRepaint_1($this)
            } else {
                $this.addNewMapping_2($gameKey, $input_)
            }
        } elseif ($this.inputMapping.isDelete_1($input_)) {
            $this.deleteCurrentMapping_0()
        } else {
            $this.setSelectedAction_1($gameKey)
        }
    }
    [void] addNewMapping_2($gameKey, $input_) {
        $METHOD_NAME = 'addNewMapping'
        $this.logUtil.putF_3($this.commonStrings.START, $this, $METHOD_NAME)
        $isInputAlreadyMapped = $this.inputMapping.getInputMapping_0().isMapped_1($input_)
        if (((-not $isInputAlreadyMapped) -and (-not $this.inputMapping.isSystemInput_1($input_)))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Add Key Mapping : GameKey: ')
            $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedGameKey))
            $stringBuffer.append_1(' Input: ')
            $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedInput))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
            $this.inputMapping.getInputMapping_0().add_2($this.selectedGameKey, $input_)
            $this.selectedInput = $input_
            $this.update_0()
        } else {
            $this.logUtil.putF_3('Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to', $this, $METHOD_NAME)
            $this.setSelectedAction_1($gameKey)
        }
    }
    [void] deleteCurrentMapping_0() {
        $METHOD_NAME = 'deleteCurrentMapping'
        $list = $this.inputMapping.getInputMapping_0().getMappedInput_1($this.selectedGameKey)
        if (($list.size_0() -gt 1)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Start GameKey: ')
            $stringBuffer.append_1('Remove Key Mapping: GameKey: ')
            $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedGameKey))
            $stringBuffer.append_1(' Input: ')
            $stringBuffer.append_1($this.stringUtil.toString_1($this.selectedInput))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
            $this.inputMapping.getInputMapping_0().remove_2($this.selectedGameKey, $this.selectedInput)
            $this.selectedInput = $this.NONE
            $this.update_0()
        } else {
            $this.logUtil.putF_3('Can''t Remove Last Key Mapping', $this, $METHOD_NAME)
        }
    }
    [void] setDefault_0() {
        $this.inputMapping.setDefault_1($this.abeClientInformation)
        $this.helpPaintable.update_2($this.NONE, $this.NONE)
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [void] update_0() {
        $this.inputMapping.update_1($this.abeClientInformation)
        $this.helpPaintable.update_2($this.selectedGameKey, $this.selectedInput)
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [void] paint_1($graphics) {
        $this.colorFillPaintable.paint_1($graphics)
        $this.helpPaintable.paint_1($graphics)
        $this.paintable.paint_1($graphics)
        ([GameCommandCanvas]$this).paint_1($graphics)
    }
}


