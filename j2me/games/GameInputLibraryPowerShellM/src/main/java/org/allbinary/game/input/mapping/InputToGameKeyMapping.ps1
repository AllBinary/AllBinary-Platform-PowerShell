# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping

class InputToGameKeyMapping : InputMapping {
    [object] $gameKeyFactory = $null
    [object] $mappedGameKeys = $null
    [object] $platformToGameKeyMapping = $null
    [object] $negativePlatformToGameKeyMapping = $null
    static [object] $instance = $null

    static InputToGameKeyMapping() {
        [InputToGameKeyMapping]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_InputToGameKeyMapping() {
        $this.gameKeyFactory = [GameKeyFactory]::getInstance_0()
        $this.mappedGameKeys = [object[]]@($this.gameKeyFactory.UP, $this.gameKeyFactory.DOWN, $this.gameKeyFactory.LEFT, $this.gameKeyFactory.RIGHT)
        $this.platformToGameKeyMapping = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.negativePlatformToGameKeyMapping = [object[]]::new(0)
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([InputToGameKeyMapping]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [InputToGameKeyMapping]::instance = [InputToGameKeyMapping]::new().jinit_InputToGameKeyMapping_0()
        }
        return [InputToGameKeyMapping]::instance
        return $null
    }
    [object] jinit_InputToGameKeyMapping_0() {
        $this.jinit_InputMapping_0()
        $this.initFields_InputToGameKeyMapping()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.clear_0()
        return $this
    }
    [void] clear_0() {
        $index = [JR]::i32($this.platformToGameKeyMapping.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.platformToGameKeyMapping[$index] = $this.gameKeyFactory.NONE
        }
    }
    [void] removeAll_0() {
        ([InputMapping]$this).removeAll_0()
        $this.clear_0()
    }
    [void] addMapping_1($inputToGameKeyMapping) {
        $index = [JR]::i32($inputToGameKeyMapping.getMaxMappable_0() - 1)
        for (; ($index -ge 0); $index--) {
            $input_ = $inputToGameKeyMapping.getInstance_1($index)
            if ((-not [JR]::eq($input_, $this.gameKeyFactory.NONE))) {
                $this.addAll_2($input_, $inputToGameKeyMapping.getMappedInput_1($input_))
            }
        }
    }
    [void] addAll_2($input_, $list) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $mappedToInput = $list.objectArray[$index]
            $this.add_2($input_, $mappedToInput)
        }
    }
    [void] add_2($input_, $mappedToInput) {
        ([InputMapping]$this).add_2($input_, $mappedToInput)
        $this.set_2($input_, $mappedToInput)
    }
    [void] remove_2($input_, $mappedToInput) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1([StringUtil]::getInstance_0().toString_1($input_)).append_1(' == ').append_1([StringUtil]::getInstance_0().toString_1($mappedToInput)).toString_0(), $this, 'InputToGameKeyMapping::remove')
        ([InputMapping]$this).remove_2($input_, $mappedToInput)
        $this.set_2($input_, $this.gameKeyFactory.NONE)
    }
    [void] set_2($input_, $mappedToInput) {
        $id = $mappedToInput.getId_0()
        if ((($id -ge 0) -and ($id -lt $this.platformToGameKeyMapping.Length))) {
            $this.platformToGameKeyMapping[$id] = $input_
        }
    }
    [object] getMaxMappable_0() {
        return $this.platformToGameKeyMapping.Length
        return $null
    }
    [object] getReverseInstance_1($id) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $inputFactory = [InputFactory]::getInstance_0()
        $index = 0
        for (; ($index -lt $this.platformToGameKeyMapping.Length); $index++) {
            if (($this.platformToGameKeyMapping[$index].getId_0() -eq $id)) {
                $input_ = $inputFactory.getInstanceById_1($index)
                if ((-not [JR]::isNull($input_))) {
                    $list.add_1($input_)
                }
            }
        }
        return $list
        return $null
    }
    [void] initGameKey_2($canvas, $gameKey) {
        $key = $canvas.getKeyCode_1($gameKey.getId_0())
        if ((($key -lt 0) -and ([JR]::i32(-$key) -lt $this.negativePlatformToGameKeyMapping.Length))) {
            $this.negativePlatformToGameKeyMapping[[JR]::i32(-$key)] = $gameKey
        } elseif (($key -gt 0)) {
            if (([JR]::eq($this.platformToGameKeyMapping[$key], $this.gameKeyFactory.NONE))) {
                $this.platformToGameKeyMapping[$key] = $gameKey
            }
        } else {
            [PreLogUtil]::putOE_4([StringMaker]::new().jinit_StringMaker_0().append_1($gameKey.toString_0()).append_1([CommonSeps]::getInstance_0().COLON_SEP).appendint_1($key).toString_0(), $this, $this.commonStrings.INIT, [Exception]::new().jinit_Exception_0())
        }
    }
    [object] getSmallestCanvasGameKeyCode_1($canvas) {
        $nextKey = 0
        $smallestKey = 0
        $index = $this.mappedGameKeys.Length
        for (; ((--$index) -ge 0); ) {
            $nextKey = $canvas.getKeyCode_1($this.mappedGameKeys[$index].getId_0())
            if (($nextKey -lt $smallestKey)) {
                $smallestKey = $nextKey
            }
        }
        return $smallestKey
        return $null
    }
    [void] init_1($canvas) {
        try {
            $negativePlatformToGameKeyMapping_l = [object[]]::new(0)
            $smallestKey = $this.getSmallestCanvasGameKeyCode_1($canvas)
            if (($smallestKey -lt 0)) {
                $smallestKey--
                if (($smallestKey -lt [JR]::i32(-256))) {
                    $smallestKey = [JR]::i32(-256)
                }
                $negativePlatformToGameKeyMapping_l = [object[]]::new([JR]::i32(-$smallestKey))
                $index = $negativePlatformToGameKeyMapping_l.Length
                for (; ((--$index) -ge 0); ) {
                    $negativePlatformToGameKeyMapping_l[$index] = $this.gameKeyFactory.NONE
                }
                $this.negativePlatformToGameKeyMapping = $negativePlatformToGameKeyMapping_l
            }
            $index = $this.mappedGameKeys.Length
            for (; ((--$index) -ge 0); ) {
                $this.initGameKey_2($canvas, $this.mappedGameKeys[$index])
            }
        } catch {
            $jcaughtN78354 = [JR]::caught($_)
            if ($true) {
                $t = $jcaughtN78354
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $t)
            } else {
                throw $jcaughtN78354
            }
        }
    }
    [object] getInstanceForCanvas_2($canvas, $id) {
        if ((($id -ge 0) -and ($id -lt $this.platformToGameKeyMapping.Length))) {
            return $this.platformToGameKeyMapping[$id]
        } elseif ((($id -lt 0) -and ([JR]::i32(-$id) -lt $this.negativePlatformToGameKeyMapping.Length))) {
            return $this.negativePlatformToGameKeyMapping[[JR]::i32(-$id)]
        } else {
            return $this.gameKeyFactory.NONE
        }
        return $null
    }
    [object] getInstance_1($id) {
        if ((($id -ge 0) -and ($id -lt $this.platformToGameKeyMapping.Length))) {
            return $this.platformToGameKeyMapping[$id]
        } elseif ((($id -lt 0) -and ([JR]::i32(-$id) -lt $this.negativePlatformToGameKeyMapping.Length))) {
            return $this.negativePlatformToGameKeyMapping[[JR]::i32(-$id)]
        } else {
            return $this.gameKeyFactory.NONE
        }
        return $null
    }
}


