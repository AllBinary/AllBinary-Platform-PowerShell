# Generated Code Do Not Modify
# package org.allbinary.game.layer

class BasicLayerPlacement : JObject {
    [object] $layerType = $null
    [object] $width = 0
    [object] $height = 0

    [void] initFields_BasicLayerPlacement() {
    }
    [object] jinit_BasicLayerPlacement_3($layerType_l, $width_l, $height_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicLayerPlacement()
        $this.layerType = $layerType_l
        $this.width = $width_l
        $this.height = $height_l
        return $this
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [object] getLayerType_0() {
        return $this.layerType
        return $null
    }
    [void] setLayerType_1($layerType_l) {
        $this.layerType = $layerType_l
    }
}


