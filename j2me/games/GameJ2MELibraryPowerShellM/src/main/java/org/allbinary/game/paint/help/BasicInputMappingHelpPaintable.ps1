# Generated Code Do Not Modify
# package org.allbinary.game.paint.help

class BasicInputMappingHelpPaintable : HelpPaintable {
    [object] $gameInputMappingArray = $null
    [object] $NONE = $null

    [void] initFields_BasicInputMappingHelpPaintable() {
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
    }
    [object] jinit_BasicInputMappingHelpPaintable_2($gameInputMappingArray_l, $basicColor_l) {
        $this.jinit_HelpPaintable_3('Help Screen', [BasicColorFactory]::getInstance_0().BLACK, $basicColor_l)
        $this.initFields_BasicInputMappingHelpPaintable()
        $this.gameInputMappingArray = $gameInputMappingArray_l
        $this.update_2($this.NONE, $this.NONE)
        return $this
    }
    [void] update_2($selectedGameKey, $selectedInput) {
        $gameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0()
        $EQUAL = ' = '
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.gameInputMappingArray.Length
        $keyInfo = [object[]]::new($size)
        $gameInputMapping = $null
        $gameKey = $null
        $list = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameInputMapping = $this.gameInputMappingArray[$index]
            $gameKey = $gameInputMapping.getGameKey_0()
            $list = $gameKeyMapping.getInputMapping_0().getMappedInput_1($gameKey)
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $keyInfo[$index] = $stringMaker.append_1($gameInputMapping.getName_0()).append_1($EQUAL).append_1($this.get_1($list)).toString_0()
        }
        ([HelpPaintable]$this).setInputInfoP_1($keyInfo)
    }
    [object] get_1($keyList) {
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $AND = 'and '
        $key = $null
        $size = $keyList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $keyList.objectArray[$index]
            $stringBuffer.append_1($key.getName_0())
            if (([JR]::i32($index + 1) -lt $keyList.size_0())) {
                if (($keyList.size_0() -eq 2)) {
                    $stringBuffer.append_1($commonSeps.SPACE).append_1($AND)
                } else {
                    if (([JR]::i32($index + 2) -eq $keyList.size_0())) {
                        $stringBuffer.append_1($commonSeps.COMMA_SEP)
                        $stringBuffer.append_1($AND)
                    } else {
                        $stringBuffer.append_1($commonSeps.COMMA_SEP)
                    }
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


