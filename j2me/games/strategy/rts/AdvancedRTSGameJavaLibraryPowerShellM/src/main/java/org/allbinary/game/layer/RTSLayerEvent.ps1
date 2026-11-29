# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerEvent : AllBinaryEventObject {
    [object] $rtsLayer = $null

    [void] initFields_RTSLayerEvent() {
        $this.rtsLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
    }
    [object] jinit_RTSLayerEvent_1($rtsLayer_l) {
        $this.jinit_AllBinaryEventObject_1($rtsLayer_l)
        $this.initFields_RTSLayerEvent()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("RTSLayerEvent: `n")
        $stringBuffer.append_1('RTSLayer: ')
        $stringBuffer.append_1($this.getRtsLayer_0().toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getRtsLayer_0() {
        return $this.rtsLayer
        return $null
    }
    [void] setRtsLayer_1($rtsLayer_l) {
        $this.rtsLayer = $rtsLayer_l
    }
}


