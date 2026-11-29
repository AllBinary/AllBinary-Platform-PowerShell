# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop

class DropLayerFactory : JObject {
    [object] $list = $null
    [object] $basicArrayListUtil = $null
    static [object] $DROP_LAYER_FACTORY = $null

    static DropLayerFactory() {
        [DropLayerFactory]::DROP_LAYER_FACTORY = [DropLayerFactory]::new().jinit_DropLayerFactory_0()
    }

    [void] initFields_DropLayerFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_DropLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DropLayerFactory()
        return $this
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    static [object] getInstance_0() {
        return [DropLayerFactory]::DROP_LAYER_FACTORY
        return $null
    }
    [object] getSize_0() {
        return $this.list.size_0()
        return $null
    }
    [object] getRandomInstance_0() {
        return $this.basicArrayListUtil.getRandom_1($this.list)
        return $null
    }
    [void] add_1($layerInterfaceFactoryInterface) {
        $this.list.add_1($layerInterfaceFactoryInterface)
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


