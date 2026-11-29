# Generated Code Do Not Modify
# package org.allbinary.game.tracking

class TrackingEvent : AllBinaryEventObject {
    [object] $layerInterface = $null

    [void] initFields_TrackingEvent() {
        $this.layerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }
    [object] jinit_TrackingEvent_1($allBinaryLayerInterface) {
        $this.jinit_AllBinaryEventObject_1($allBinaryLayerInterface)
        $this.initFields_TrackingEvent()
        if ((-not [JR]::eq($allBinaryLayerInterface, [TrackingEventHandler]::getInstance_0()))) {
            $this.setLayerInterface_1($allBinaryLayerInterface)
        }
        return $this
    }
    [void] init_1($anyType) {
        $this.setSource_1($anyType)
    }
    [object] getLayerInterface_0() {
        return $this.layerInterface
        return $null
    }
    [void] setLayerInterface_1($layerInterface_l) {
        $this.layerInterface = $layerInterface_l
    }
    [void] setLayerInterfaceForCircularStaticPool_1($layerInterface_l) {
        $this.layerInterface = $layerInterface_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("TrackingEvent: `n")
        $stringBuffer.append_1('LayerInterface: ')
        $stringBuffer.append_1($this.layerInterface.toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


