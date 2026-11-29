# Generated Code Do Not Modify
# package org.allbinary.game.layer

class PlayerOwnedRTSLayers : JObject {
    [object] $rtsLayerList = $null

    [void] initFields_PlayerOwnedRTSLayers() {
        $this.rtsLayerList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_PlayerOwnedRTSLayers_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlayerOwnedRTSLayers()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('All: ')
        $stringBuffer.appendint_1($this.rtsLayerList.size_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


