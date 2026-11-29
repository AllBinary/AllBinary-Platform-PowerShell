# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickedUpLayerInterfaceFactoryBase : JObject {
    static [string] $jinterfaces = ' PickedUpLayerInterfaceFactoryInterface '
    static [object] $NULL_PICKED_UP_LAYER_FACTORY_BASE = $null

    static PickedUpLayerInterfaceFactoryBase() {
        [PickedUpLayerInterfaceFactoryBase]::NULL_PICKED_UP_LAYER_FACTORY_BASE = [PickedUpLayerInterfaceFactoryBase]::new().jinit_PickedUpLayerInterfaceFactoryBase_0()
    }

    [void] initFields_PickedUpLayerInterfaceFactoryBase() {
    }

    [object] jinit_PickedUpLayerInterfaceFactoryBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_PickedUpLayerInterfaceFactoryBase()
        return $this
    }
    [object] getIconLayer_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getAnimationInterface_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getPickedUpLayerType_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


