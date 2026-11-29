# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class PlayerTopViewCharacterBehavior : TopViewCharacterBehavior {
    [object] $logUtil = $null

    [void] initFields_PlayerTopViewCharacterBehavior() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_PlayerTopViewCharacterBehavior_0() {
        $this.jinit_TopViewCharacterBehavior_0()
        $this.initFields_PlayerTopViewCharacterBehavior()
        return $this
    }
    [void] terrainEvent_6($layer, $direction, $x, $y, $geographicMapInterfaceArray, $geographicMapCellPosition) {
        [TrackingEventHandler]::getInstance_0().fireEvent_1([TrackingEventCircularStaticPool]::getInstance_0().getNextInstance_1($layer))
    }
    [void] terrainMove_4($layer, $geographicMapInterfaceArray, $x, $y) {
        $basicGeographicMapUtil = [BasicGeographicMapUtil]::getInstance_0()
        $basicGeographicMapUtil.setPosition_3($geographicMapInterfaceArray, $x, $y)
    }
    [void] moveIfOnScreen_3($layer, $ax, $ay) {
    }
    [object] isTiledLayerMoveable_3($terrainTiledLayer, $x, $y) {
        return (((([JR]::i32($terrainTiledLayer.getXP_0() + [DisplayInfoSingleton]::getInstance_0().getLastWidth_0()) -lt $terrainTiledLayer.getWidth_0()) -or ($x -lt 0))) -and ((($terrainTiledLayer.getXP_0() -gt 0) -or ($x -gt 0))))
        return $null
    }
}


