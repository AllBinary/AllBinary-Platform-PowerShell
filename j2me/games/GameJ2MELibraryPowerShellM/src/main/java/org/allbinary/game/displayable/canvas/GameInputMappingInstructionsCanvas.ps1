# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameInputMappingInstructionsCanvas : GameCommandCanvas {
    [object] $drawStringUtil = $null
    [object] $TITLE = $null
    [object] $instructions = $null
    [object] $colorFillPaintable = $null
    [object] $anchor = 0
    static [object] $DISPLAY = $null
    static [object] $CLOSE = $null
    static [object] $NAME = 'GameInputMappingInstructionsCanvas'

    static GameInputMappingInstructionsCanvas() {
        [GameInputMappingInstructionsCanvas]::DISPLAY = [JCommand]::new().jinit_JCommand_4('Help', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        [GameInputMappingInstructionsCanvas]::CLOSE = [JCommand]::new().jinit_JCommand_4('Close', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
    }

    [void] initFields_GameInputMappingInstructionsCanvas() {
        $this.drawStringUtil = [DrawStringUtil]::getInstance_0()
        $this.TITLE = 'Input Instructions'
        $this.instructions = [object[]]@('Add Input Mapping:', '1. Select the desired action by generating a currently defined input for a given action.', '(Example: Press the ''1'' key to select the Fire action)', '2. Make the newly desired input for the selected action.', '(Example: Press ''f'' to add it to the selected action)', 'Note: If the input is already mapped to another action then it will not be added. You', 'will need to deleted from the other action before adding it to another.', 'Warning: Not all keys map for a given platform and show as Unknown.', [StringUtil]::getInstance_0().EMPTY_STRING, 'Remove Input Mapping:', '1. Select the desired action by generating a currently defined input for a given action.', '(Example: Press the key ''1'' to select the Fire action)', '2. Select a mapped input for the selected action.', '(Example: Press the key ''1'' to select the ''1'' key input for the selected Fire action)', '3. Press the Delete Key.')
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_GameInputMappingInstructionsCanvas_2($commandListener_l, $allBinaryGameLayerManager) {
        $this.jinit_GameCommandCanvas_4($commandListener_l, [GameInputMappingInstructionsCanvas]::NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.initFields_GameInputMappingInstructionsCanvas()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.colorFillPaintable = [ColorFillPaintableFactory]::getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), $false)
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameInputMappingInstructionsCanvas]::CLOSE)
        $this.setCommandListener_1($cmdListener)
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $this.colorFillPaintable.paint_1($graphics)
        $halfWidth = $this.displayInfo.getLastHalfWidth_0()
        $beginWidth = (([int]$graphics.getFont_0().stringWidth_1($this.TITLE) -shr 1))
        $graphics.setColor_1($this.foregroundColor)
        $graphics.drawString_4($this.TITLE, [JR]::i32($halfWidth - $beginWidth), $this.fontHeight, $this.anchor)
        $this.drawStringUtil.drawCenterStrings_6($graphics, $this.instructions, $this.displayInfo.getLastWidth_0(), $this.fontHeight, $halfWidth, (3 * $this.fontHeight))
        ([GameCommandCanvas]$this).paint_1($graphics)
    }
}


