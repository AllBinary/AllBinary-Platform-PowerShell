# Generated Code Do Not Modify
# package org.allbinary.game.input

class ScrollMapPlayerGameInput : PlayerGameInput {
    [object] $inputProcessorArray = $null
    [object] $border = 0
    [object] $inputList = $null
    [object] $isSingleKeyProcessing = $false
    [object] $geographicMapInterface = $null
    [object] $maxBottom = 0
    [object] $maxRight = 0
    [object] $scrollMapEvent = $null

    [void] initFields_ScrollMapPlayerGameInput() {
        $this.inputProcessorArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
        $this.border = 150
        $this.isSingleKeyProcessing = ([Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_REPEAT_PRESS) -or [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().SINGLE_KEY_PRESS))
        $this.scrollMapEvent = [ScrollMapEvent]::new().jinit_ScrollMapEvent_1($this)
    }
    [object] jinit_ScrollMapPlayerGameInput_3($geographicMapInterface_l, $list, $playerInputId_l) {
        $this.jinit_PlayerGameInput_3($list, [BasicArrayListD]::new().jinit_BasicArrayListD_0(), $playerInputId_l)
        $this.initFields_ScrollMapPlayerGameInput()
        $this.initInputProcessors_0()
        $this.geographicMapInterface = $geographicMapInterface_l
        $this.inputList = $list
        $this.init_0()
        return $this
    }
    [void] move_2($dx, $dy) {
        $terrainTiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $terrainTiledLayer.moveDXY_2([JR]::i32(-$dx), [JR]::i32(-$dy))
        $this.scrollMapEvent.setDxDy_2([JR]::i32(-$dx), [JR]::i32(-$dy))
        [ScrollMapEventHandler]::getInstance_0().fireEvent_1($this.scrollMapEvent)
    }
    [void] init_0() {
        $this.maxBottom = $this.getSpecialHeight_0()
        $this.maxRight = $this.getSpecialWidth_0()
    }
    [void] scrollMiddleX_0() {
        $terrainTiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.move_2([JR]::i32(-$terrainTiledLayer.getXP_0()), 0)
        if (($terrainTiledLayer.getWidth_0() -lt $displayInfo.getLastWidth_0())) {
            $diffX = (([int]([JR]::i32($displayInfo.getLastWidth_0() - $terrainTiledLayer.getWidth_0())) -shr 1))
            $this.move_2([JR]::i32(-$diffX), 0)
        } else {
            $diffX = (([int]([JR]::i32($terrainTiledLayer.getWidth_0() - $displayInfo.getLastWidth_0())) -shr 1))
            $this.move_2($diffX, 0)
        }
    }
    [void] scrollY_1($anchor) {
        $terrainTiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (($anchor -eq [Graphics]::TOP)) {
            $this.logUtil.putF_3('Top', $this, 'scrollY')
        } elseif (($anchor -eq [Graphics]::BOTTOM)) {
            $this.logUtil.putF_3('Bottom', $this, 'scrollY')
            $diffY = ([JR]::i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0()))
            $this.move_2(0, $diffY)
        } elseif (($anchor -eq [Graphics]::VCENTER)) {
            $this.logUtil.putF_3('Center', $this, 'scrollY')
            $diffY = [JR]::idiv(([JR]::i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0())), 2)
            $this.move_2(0, $diffY)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such Anchor Supported'))
        }
    }
    [void] up_0() {
        $y = [JR]::i32($this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() - 10)
        if ($this.keepOnMapMinY_1($y)) {
            $this.move_2(0, [JR]::i32(-10))
        }
    }
    [void] down_0() {
        $y = [JR]::i32([JR]::i32(-$this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) + 10)
        if ($this.keepOnMapMaxY_1($y)) {
            $this.move_2(0, 10)
        }
    }
    [void] right_0() {
        $x = [JR]::i32($this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() + 10)
        if ($this.keepOnMapMinX_1($x)) {
            $this.move_2(10, 0)
        }
    }
    [void] left_0() {
        $x = [JR]::i32([JR]::i32(-$this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) - 10)
        if ($this.keepOnMapMaxX_1($x)) {
            $this.move_2([JR]::i32(-10), 0)
        }
    }
    [void] initInputProcessors_0() {
        $this.inputProcessorArray[[Canvas]::UP] = [ScrollMapUpGameInputProcessor]::new().jinit_ScrollMapUpGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::DOWN] = [ScrollMapDownGameInputProcessor]::new().jinit_ScrollMapDownGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_NUM9] = [ScrollMapRightGameInputProcessor]::new().jinit_ScrollMapRightGameInputProcessor_1($this)
        $this.inputProcessorArray[[Canvas]::KEY_NUM7] = [ScrollMapLeftGameInputProcessor]::new().jinit_ScrollMapLeftGameInputProcessor_1($this)
        [GameInputProcessorUtil]::init_1($this.inputProcessorArray)
    }
    [void] processInputKey_1($key) {
        $this.inputProcessorArray[$key].processEvent_2([AllBinaryGameLayerManager]::getNullInstance_0(), [GameKeyEvent]::NONE)
    }
    [void] processInput_1($layerManager) {
        try {
            $size = $this.inputList.size_0()
            $key = 0
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameKeyEvent = $this.inputList.get_1($index)
                $key = $gameKeyEvent.getKey_0()
                $this.processInputKey_1($key)
            }
            if ($this.isSingleKeyProcessing) {
                $this.clear_0()
            } else {
                $this.update_0()
            }
        } catch {
            $jcaughtN81863 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81863, [Exception])) {
                $e = $jcaughtN81863
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.PROCESS_INPUT, $e)
            } else {
                throw $jcaughtN81863
            }
        }
    }
    [object] getSpecialHeight_0() {
        $terrainTiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (($terrainTiledLayer.getHeight_0() -gt $displayInfo.getLastHeight_0())) {
            return [JR]::i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0())
        } else {
            return [JR]::i32([JR]::i32($displayInfo.getLastHeight_0() - $terrainTiledLayer.getHeight_0()) + $terrainTiledLayer.getCellHeight_0())
        }
        return $null
    }
    [object] getSpecialWidth_0() {
        $terrainTiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        if (($terrainTiledLayer.getWidth_0() -gt $displayInfo.getLastWidth_0())) {
            return [JR]::i32($terrainTiledLayer.getWidth_0() - $displayInfo.getLastWidth_0())
        } else {
            return [JR]::i32([JR]::i32($displayInfo.getLastWidth_0() - $terrainTiledLayer.getWidth_0()) + $terrainTiledLayer.getCellWidth_0())
        }
        return $null
    }
    [object] keepOnMapMaxY_1($newY) {
        $y = $this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
        if (($y -gt [JR]::i32($this.maxBottom + $this.border))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] keepOnMapMinY_1($newY) {
        $y = $this.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
        if (($y -lt [JR]::i32(-$this.border))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] keepOnMapMaxX_1($newX) {
        $x = $this.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
        if (($x -lt [JR]::i32([JR]::i32(-$this.maxRight) - $this.border))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] keepOnMapMinX_1($newX) {
        $x = $this.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
        if (($x -gt $this.border)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


