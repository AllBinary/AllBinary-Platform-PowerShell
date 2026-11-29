# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class CountedPickedUpLayerInterfaceFactoryPool : JObject {
    [object] $list = $null
    static [object] $SINGLETON = $null

    static CountedPickedUpLayerInterfaceFactoryPool() {
        [CountedPickedUpLayerInterfaceFactoryPool]::SINGLETON = [CountedPickedUpLayerInterfaceFactoryPool]::new().jinit_CountedPickedUpLayerInterfaceFactoryPool_0()
    }

    [void] initFields_CountedPickedUpLayerInterfaceFactoryPool() {
    }
    [object] jinit_CountedPickedUpLayerInterfaceFactoryPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_CountedPickedUpLayerInterfaceFactoryPool()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
    static [object] getInstance_0() {
        return [CountedPickedUpLayerInterfaceFactoryPool]::SINGLETON
        return $null
    }
    static [void] init_0() {
        [CountedPickedUpLayerInterfaceFactoryPool]::SINGLETON = [CountedPickedUpLayerInterfaceFactoryPool]::new().jinit_CountedPickedUpLayerInterfaceFactoryPool_0()
    }
}


