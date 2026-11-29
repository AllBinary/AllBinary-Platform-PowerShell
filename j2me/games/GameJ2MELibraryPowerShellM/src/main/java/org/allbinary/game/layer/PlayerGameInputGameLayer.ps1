# Generated Code Do Not Modify
# package org.allbinary.game.layer

class PlayerGameInputGameLayer : AllBinaryGameLayer {
    static [string] $jinterfaces = ' PlayerGameInputCompositeInterface '
    [object] $playerGameInput = $null

    [void] initFields_PlayerGameInputGameLayer() {
    }
    [object] jinit_PlayerGameInputGameLayer_1($playerInputId) {
        $this.jinit_AllBinaryGameLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0), [StaticViewPosition]::new().jinit_StaticViewPosition_3(0, 0, 0))
        $this.initFields_PlayerGameInputGameLayer()
        $this.playerGameInput = [PlayerGameInput]::new().jinit_PlayerGameInput_3($this.getGameKeyEventList_0(), [BasicArrayListD]::new().jinit_BasicArrayListD_0(), $playerInputId)
        $canvasStrings = [CanvasStrings]::getInstance_0()
        $this.logUtil.putF_3('Danger Danger Danger: Should Not Be Called Except For Testing Input', $this, $canvasStrings.PAINT)
        return $this
    }
    [object] getPlayerGameInput_0() {
        return $this.playerGameInput
        return $null
    }
    [void] initInputProcessors_0() {
    }
    [void] processInput_1($myManager) {
    }
    [void] paint_1($graphics) {
    }
}


