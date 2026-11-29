# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop

class PlacedLayerFactory : JObject {
    [object] $list = $null
    [object] $basicArrayListUtil = $null
    static [object] $instance = $null

    static PlacedLayerFactory() {
        [PlacedLayerFactory]::instance = [PlacedLayerFactory]::new().jinit_PlacedLayerFactory_0()
    }

    [void] initFields_PlacedLayerFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_PlacedLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlacedLayerFactory()
        return $this
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    static [object] getInstance_0() {
        return [PlacedLayerFactory]::instance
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
}


