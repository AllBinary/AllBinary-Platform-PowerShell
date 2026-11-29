# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class CountedPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory {
    static [string] $jinterfaces = ' CountedPickedUpLayerInterfaceFactoryInterface '
    [object] $id = 0
    static [object] $NULL_COUNTED_PICKUP_LAYER_FACTORY = $null

    static CountedPickedUpLayerInterfaceFactory() {
        [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY = [CountedPickedUpLayerInterfaceFactory]::new().jinit_CountedPickedUpLayerInterfaceFactory_3([PickedUpLayerTypeFactory]::getInstance_0().NONE, [IconLayer]::NULL_ICON_LAYER, [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0))
    }

    [void] initFields_CountedPickedUpLayerInterfaceFactory() {
    }
    [object] jinit_CountedPickedUpLayerInterfaceFactory_3($pickeUpLayerType, $iconLayer_l, $animationInterface_l) {
        $this.jinit_PickedUpLayerInterfaceFactory_3($pickeUpLayerType, $iconLayer_l, $animationInterface_l)
        $this.initFields_CountedPickedUpLayerInterfaceFactory()
        $list = [CountedPickedUpLayerInterfaceFactoryPool]::getInstance_0().getList_0()
        $this.id = $list.size_0()
        $list.add_1($this)
        return $this
    }
    [object] getNextInstance_4($hashtable, $x, $y, $z) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $null
    }
    [object] getTotal_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
}


