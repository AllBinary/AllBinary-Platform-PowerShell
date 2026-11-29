# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AllBinaryGameLayerManager : AllBinaryLayerManager {
    [object] $backgroundBasicColor = $null
    [object] $foregroundBasicColor = $null
    [object] $gameInfo = $null
    [object] $playerGameInputCompositeInterface = $null
    static [object] $NULL_ALLBINARY_LAYER_MANAGER = $null
    static [object] $ID = $null

    static AllBinaryGameLayerManager() {
        [AllBinaryGameLayerManager]::NULL_ALLBINARY_LAYER_MANAGER = [NullUtil]::getInstance_0().NULL_OBJECT
        [AllBinaryGameLayerManager]::ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(22)
    }

    [void] initFields_AllBinaryGameLayerManager() {
        $this.playerGameInputCompositeInterface = [NullPlayerGameInputComposite]::NULL_PLAYER_GAME_INPUT_COMPOSITE
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([AllBinaryGameLayerManager]::NULL_ALLBINARY_LAYER_MANAGER, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AllBinaryGameLayerManager]::NULL_ALLBINARY_LAYER_MANAGER = [AllBinaryGameLayerManager]::new().jinit_AllBinaryGameLayerManager_3([BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE, [GameInfo]::NONE)
        }
        return [AllBinaryGameLayerManager]::NULL_ALLBINARY_LAYER_MANAGER
        return $null
    }
    [object] jinit_AllBinaryGameLayerManager_3($backgroundBasicColor_l, $foregroundBasicColor_l, $gameInfo_l) {
        $this.jinit_AllBinaryLayerManager_0()
        $this.initFields_AllBinaryGameLayerManager()
        $this.backgroundBasicColor = $backgroundBasicColor_l
        $this.foregroundBasicColor = $foregroundBasicColor_l
        $itemColorFactory = [ItemColorFactory]::getInstance_0()
        $itemColorFactory.INVERT_PAINT = $this.backgroundBasicColor.intValue_0()
        $itemColorFactory.PAINT = $this.foregroundBasicColor.intValue_0()
        $this.gameInfo = $gameInfo_l
        return $this
    }
    [object] getLayerManager_0() {
        return $this
        return $null
    }
    [void] init_0() {
    }
    [object] getBackgroundBasicColor_0() {
        return $this.backgroundBasicColor
        return $null
    }
    [void] setBackgroundBasicColor_1($backgroundBasicColor_l) {
        $this.backgroundBasicColor = $backgroundBasicColor_l
        [ItemColorFactory]::getInstance_0().INVERT_PAINT = $this.backgroundBasicColor.intValue_0()
    }
    [object] getForegroundBasicColor_0() {
        return $this.foregroundBasicColor
        return $null
    }
    [void] setForegroundBasicColor_1($foregroundBasicColor_l) {
        $this.foregroundBasicColor = $foregroundBasicColor_l
        [ItemColorFactory]::getInstance_0().PAINT = $this.foregroundBasicColor.intValue_0()
    }
    [object] getGameInfo_0() {
        return $this.gameInfo
        return $null
    }
    [void] setGameInfo_1($gameInfo_l) {
        $this.gameInfo = $gameInfo_l
    }
    [void] setLayerProcessorList_1($list_l) {
        $layerProcessorInterfaceArray = [object[]]::new($list_l.size_0())
        $size = $layerProcessorInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerProcessorInterfaceArray[$index] = $list_l.objectArray[$index]
        }
        $this.setLayerProcessorArray_1($layerProcessorInterfaceArray)
    }
    [void] setPlayerGameInputCompositeInterface_1($playerGameInputCompositeInterface_l) {
        $this.playerGameInputCompositeInterface = $playerGameInputCompositeInterface_l
    }
    [object] getPlayerGameInputCompositeInterface_0() {
        return $this.playerGameInputCompositeInterface
        return $null
    }
}


