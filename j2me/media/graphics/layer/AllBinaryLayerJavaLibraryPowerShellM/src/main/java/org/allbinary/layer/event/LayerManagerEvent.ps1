# Generated Code Do Not Modify
# package org.allbinary.layer.event

class LayerManagerEvent : AllBinaryEventObject {
    [object] $layerInterface = $null
    [object] $crud = $null

    [void] initFields_LayerManagerEvent() {
        $this.layerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }
    [object] jinit_LayerManagerEvent_2($layerManager, $crud_l) {
        $this.jinit_AllBinaryEventObject_1($layerManager)
        $this.initFields_LayerManagerEvent()
        $this.crud = $crud_l
        return $this
    }
    [object] getLayerInterface_0() {
        return $this.layerInterface
        return $null
    }
    [void] setLayerInterface_1($layerInterface_l) {
        $this.layerInterface = $layerInterface_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("LayerManagerEvent: `n")
        $stringBuffer.append_1('LayerInterface: ')
        $stringBuffer.append_1($this.getLayerInterface_0().toString_0())
        $stringBuffer.append_1("`nCRUD: ")
        $stringBuffer.append_1($this.crud)
        return $stringBuffer.toString_0()
        return $null
    }
}


