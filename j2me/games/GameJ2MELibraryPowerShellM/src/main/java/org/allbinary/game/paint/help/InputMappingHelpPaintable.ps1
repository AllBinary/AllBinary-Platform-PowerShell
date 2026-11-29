# Generated Code Do Not Modify
# package org.allbinary.game.paint.help

class InputMappingHelpPaintable : HelpPaintable {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $stringUtil = $null
    [object] $basicColorFactory = $null
    [object] $NONE = $null
    [object] $EMPTY_STRING = $null
    [object] $gameInputMappingArray = $null
    [object] $keyMappingArray = $null
    [object] $actionBasicColor = $null
    [object] $inputBasicColorArray = $null
    [object] $selectedBasicColor = $null
    [object] $updateMyFontProperties = $null
    static [object] $AND = ' and '
    static [object] $SEP = ', '
    static [object] $MORE_THAN_TWO_IN_LIST_AND = ', and '

    [void] initFields_InputMappingHelpPaintable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.keyMappingArray = [object[]]::new(0)
        $this.actionBasicColor = [BasicColorUtil]::getInstance_0().ZERO_ARRAY
        $this.inputBasicColorArray = [JR]::newArray2('object', 0, 0)
        $this.updateMyFontProperties = [UpdateMyFontProperties]::new().jinit_UpdateMyFontProperties_0()
    }
    [object] jinit_InputMappingHelpPaintable_3($gameInputMappingArray_l, $backgroundBasicColor, $basicColor_l) {
        $this.jinit_HelpPaintable_3('Input Mapping', $backgroundBasicColor, $basicColor_l)
        $this.initFields_InputMappingHelpPaintable()
        $this.gameInputMappingArray = $gameInputMappingArray_l
        $this.update_2($this.NONE, $this.NONE)
        if ((([JR]::eq($backgroundBasicColor, $this.basicColorFactory.WHITE)) -or ([JR]::eq($basicColor_l, $this.basicColorFactory.WHITE)))) {
            $this.selectedBasicColor = $this.basicColorFactory.RED
        } else {
            $this.selectedBasicColor = $this.basicColorFactory.WHITE
        }
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $updateMyFontProperties_l = [UpdateMyFontProperties]::new().jinit_UpdateMyFontProperties_0()
        $updateMyFontProperties_l.charHeight = $font.getHeight_0()
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $inputInfo_l = $this.inputInfo
        $size = $inputInfo_l.Length
        $updateMyFontProperties_l.actionStringArray = [object[]]::new($size)
        $updateMyFontProperties_l.keymappingBeginWidthArray = [int[]]::new($size)
        $updateMyFontProperties_l.actionStringDeltaXArray = [int[]]::new($size)
        $updateMyFontProperties_l.inputDeltaXArray = [JR]::newArray2('int', $size, 0)
        $updateMyFontProperties_l.sepArray = [JR]::newArray2('object', $size, 0)
        $updateMyFontProperties_l.sepWidthArray = [JR]::newArray2('int', $size, 0)
        $list = $null
        $keyMappings = $null
        $actionString = $null
        $input_ = $null
        $size2 = 0
        $index = 0
        for (; ($index -lt $size); $index++) {
            $list = $this.keyMappingArray[$index]
            $keyMappings = $this.get_1($list)
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $actionString = $stringMaker.append_1($inputInfo_l[$index]).append_1($this.commonSeps.COLON).append_1($this.commonSeps.SPACE).append_1($this.commonSeps.SPACE).toString_0()
            $updateMyFontProperties_l.actionStringArray[$index] = $actionString
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $updateMyFontProperties_l.keymappingBeginWidthArray[$index] = (([int]$font.stringWidth_1($stringMaker.append_1($updateMyFontProperties_l.actionStringArray[$index]).append_1($keyMappings).toString_0()) -shr 1))
            $updateMyFontProperties_l.actionStringDeltaXArray[$index] = $font.stringWidth_1($actionString)
            $size2 = $list.size_0()
            $updateMyFontProperties_l.inputDeltaXArray[$index] = [int[]]::new($size2)
            $updateMyFontProperties_l.sepArray[$index] = [object[]]::new($size2)
            $updateMyFontProperties_l.sepWidthArray[$index] = [int[]]::new($size2)
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $input_ = $list.objectArray[$index2]
                $updateMyFontProperties_l.inputDeltaXArray[$index][$index2] = $font.stringWidth_1($input_.getName_0())
                $updateMyFontProperties_l.sepArray[$index][$index2] = $this.EMPTY_STRING
                if (([JR]::i32($index2 + 1) -lt $list.size_0())) {
                    if (($list.size_0() -eq 2)) {
                        $updateMyFontProperties_l.sepArray[$index][$index2] = [InputMappingHelpPaintable]::AND
                    } else {
                        if (([JR]::i32($index2 + 2) -eq $list.size_0())) {
                            $updateMyFontProperties_l.sepArray[$index][$index2] = [InputMappingHelpPaintable]::MORE_THAN_TWO_IN_LIST_AND
                        } else {
                            $updateMyFontProperties_l.sepArray[$index][$index2] = [InputMappingHelpPaintable]::SEP
                        }
                    }
                }
                if ((-not [JR]::eq($updateMyFontProperties_l.sepArray[$index][$index2], $this.EMPTY_STRING))) {
                    $updateMyFontProperties_l.sepWidthArray[$index][$index2] = $font.stringWidth_1($updateMyFontProperties_l.sepArray[$index][$index2])
                }
            }
        }
        $this.updateMyFontProperties = $updateMyFontProperties_l
        ([HelpPaintable]$this).updateMeasurement_1($graphics)
    }
    [void] update_2($selectedGameKey, $selectedInput) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $this.logUtil.putF_3($stringMaker.append_1([CommonLabels]::getInstance_0().START_LABEL).append_1('selected GameKey: ').append_1($this.stringUtil.toString_1($selectedGameKey)).append_1(' Input: ').append_1($this.stringUtil.toString_1($selectedInput)).toString_0(), $this, $this.commonStrings.UPDATE)
        $gameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0()
        $size = $this.gameInputMappingArray.Length
        $keyInfo = [object[]]::new($size)
        $keyMappingArray_l = [object[]]::new($size)
        $actionBasicColor_l = [object[]]::new($size)
        $inputBasicColorArray_l = [object[]]::new($size)
        $gameInputMapping = $null
        $gameKey = $null
        $list = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameInputMapping = $this.gameInputMappingArray[$index]
            $gameKey = $gameInputMapping.getGameKey_0()
            $list = $gameKeyMapping.getInputMapping_0().getMappedInput_1($gameKey)
            $size2 = $list.size_0()
            $inputBasicColorArray_l[$index] = [object[]]::new($size2)
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $inputBasicColorArray_l[$index][$index2] = $this.basicColor
            }
            if (([JR]::eq($gameKey, $selectedGameKey))) {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $this.logUtil.putF_3($stringMaker.append_1('Found: selected GameKey: ').append_1($this.stringUtil.toString_1($selectedGameKey)).toString_0(), $this, $this.commonStrings.UPDATE)
                $actionBasicColor_l[$index] = $this.selectedBasicColor
                $indexOfSelectedInput = $list.indexOf_1($selectedInput)
                if (($indexOfSelectedInput -ge 0)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0())
                    $this.logUtil.putF_3($stringMaker.append_1('Found: selected Input: ').append_1($this.stringUtil.toString_1($selectedInput)).toString_0(), $this, $this.commonStrings.UPDATE)
                    $inputBasicColorArray_l[$index][$indexOfSelectedInput] = $this.selectedBasicColor
                }
            } else {
                $actionBasicColor_l[$index] = $this.basicColor
            }
            $keyInfo[$index] = $gameInputMapping.getName_0()
            $keyMappingArray_l[$index] = $list
        }
        $this.keyMappingArray = $keyMappingArray_l
        $this.actionBasicColor = $actionBasicColor_l
        $this.inputBasicColorArray = $inputBasicColorArray_l
        ([HelpPaintable]$this).setInputInfoP_1($keyInfo)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [object] get_1($keyList) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $key = $null
        $size = $keyList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $keyList.objectArray[$index]
            $stringBuffer.append_1($key.getName_0())
            if (([JR]::i32($index + 1) -lt $keyList.size_0())) {
                if (($keyList.size_0() -eq 2)) {
                    $stringBuffer.append_1([InputMappingHelpPaintable]::AND)
                } else {
                    if (([JR]::i32($index + 2) -eq $keyList.size_0())) {
                        $stringBuffer.append_1([InputMappingHelpPaintable]::MORE_THAN_TWO_IN_LIST_AND)
                    } else {
                        $stringBuffer.append_1([InputMappingHelpPaintable]::SEP)
                    }
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $halfWidth = $this.displayInfo.getLastHalfWidth_0()
        $graphics.setColor_1($this.basicColor.intValue_0())
        $graphics.drawString_4($this.title, ($halfWidth - $this.titleBeginWidth), $this.updateMyFontProperties.charHeight, $this.anchor)
        $inputInfo_l = $this.inputInfo
        $size = $inputInfo_l.Length
        $y = 0
        $deltaX = 0
        $size2 = 0
        $actionString = $null
        $input_ = $null
        $list = $null
        $sep_l = $null
        $beginWidth = 0
        $index = 0
        for (; ($index -lt $size); $index++) {
            $y = [JR]::imul(([JR]::i32($index + 3)), $this.updateMyFontProperties.charHeight)
            $deltaX = 0
            $list = $this.keyMappingArray[$index]
            $size2 = $list.size_0()
            $beginWidth = $this.updateMyFontProperties.keymappingBeginWidthArray[$index]
            $graphics.setColor_1($this.actionBasicColor[$index].intValue_0())
            $actionString = $this.updateMyFontProperties.actionStringArray[$index]
            $graphics.drawString_4($actionString, [JR]::i32([JR]::i32($halfWidth - $beginWidth) + $deltaX), $y, $this.anchor)
            $deltaX = [JR]::i32($deltaX + $this.updateMyFontProperties.actionStringDeltaXArray[$index])
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $input_ = $list.objectArray[$index2]
                $graphics.setColor_1($this.inputBasicColorArray[$index][$index2].intValue_0())
                $graphics.drawString_4($input_.getName_0(), [JR]::i32([JR]::i32($halfWidth - $beginWidth) + $deltaX), $y, $this.anchor)
                $deltaX = [JR]::i32($deltaX + $this.updateMyFontProperties.inputDeltaXArray[$index][$index2])
                $sep_l = $this.updateMyFontProperties.sepArray[$index][$index2]
                $graphics.setColor_1($this.basicColor.intValue_0())
                $graphics.drawString_4($sep_l, [JR]::i32([JR]::i32($halfWidth - $beginWidth) + $deltaX), $y, $this.anchor)
                $deltaX = [JR]::i32($deltaX + $this.updateMyFontProperties.sepWidthArray[$index][$index2])
            }
        }
    }
}


