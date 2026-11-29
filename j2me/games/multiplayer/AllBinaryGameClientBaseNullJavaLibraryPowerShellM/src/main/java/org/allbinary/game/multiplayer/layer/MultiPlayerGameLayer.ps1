# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

class MultiPlayerGameLayer : CollidableDestroyableDamageableLayer {
    static [string] $jinterfaces = ' MultiPlayerGameLayerInterface '

    [void] initFields_MultiPlayerGameLayer() {
    }
    [object] jinit_MultiPlayerGameLayer_5($remoteInfo, $groupInterface_l, $name_l, $layerInfo, $viewPosition_l) {
        $this.jinit_CollidableDestroyableDamageableLayer_4($groupInterface_l, $name_l, $layerInfo, $viewPosition_l)
        $this.initFields_MultiPlayerGameLayer()
        return $this
    }
    [object] getMultiplayerBehavior_0() {
        return [MultiplayerBehavior]::NULL_MULTIPLAYER_BEHAVIOR
        return $null
    }
    [void] setPingInfo_1($show) {
    }
    [void] setFiring_1($firing) {
    }
    [object] getFiring_0() {
        return 0
        return $null
    }
}


