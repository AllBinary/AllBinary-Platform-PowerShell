# Generated Code Do Not Modify
# package org.allbinary.game.layer

class GameLayerUtil : JObject {

    [void] initFields_GameLayerUtil() {
    }
    [object] jinit_GameLayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameLayerUtil()
        return $this
    }
    static [object] isOnScreen_1($layer) {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $viewPosition = $layer.getViewPosition_0()
        return [GameLayerUtil]::isInside_8($viewPosition.getX_0(), $viewPosition.getY_0(), $viewPosition.getX2_0(), $viewPosition.getY2_0(), 0, 0, $displayInfo.getLastWidth_0(), $displayInfo.getLastHeight_0())
        return $null
    }
    static [object] isInside_8($rectX1, $rectY1, $rectX2, $rectY2, $rect2X1, $rect2Y1, $rect2X2, $rect2Y2) {
        if ((((($rectX1 -gt $rect2X1) -and ($rectX2 -lt $rect2X2)) -and ($rectY1 -gt $rect2Y1)) -and ($rectY2 -lt $rect2Y2))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


