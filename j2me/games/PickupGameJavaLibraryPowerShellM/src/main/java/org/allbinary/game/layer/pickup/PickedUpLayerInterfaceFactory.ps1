# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactoryBase {
    [object] $pickedUpLayerType = $null
    [object] $iconLayer = $null
    [object] $animationInterface = $null

    [void] initFields_PickedUpLayerInterfaceFactory() {
    }
    [object] jinit_PickedUpLayerInterfaceFactory_3($pickeUpLayerType, $iconLayer_l, $animationInterface_l) {
        $this.jinit_PickedUpLayerInterfaceFactoryBase_0()
        $this.initFields_PickedUpLayerInterfaceFactory()
        $this.pickedUpLayerType = $pickeUpLayerType
        $this.animationInterface = $animationInterface_l
        $this.iconLayer = $iconLayer_l
        return $this
    }
    [object] getIconLayer_0() {
        return $this.iconLayer
        return $null
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [object] getPickedUpLayerType_0() {
        return $this.pickedUpLayerType
        return $null
    }
}


