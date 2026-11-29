# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackAdjacentDropLayerFactory : JObject {
    [object] $list = $null
    [object] $basicArrayListUtil = $null
    static [object] $DROP_LAYER_FACTORY = $null

    static RaceTrackAdjacentDropLayerFactory() {
        [RaceTrackAdjacentDropLayerFactory]::DROP_LAYER_FACTORY = [RaceTrackAdjacentDropLayerFactory]::new().jinit_RaceTrackAdjacentDropLayerFactory_0()
    }

    [void] initFields_RaceTrackAdjacentDropLayerFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_RaceTrackAdjacentDropLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RaceTrackAdjacentDropLayerFactory()
        return $this
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    static [object] getInstance_0() {
        return [RaceTrackAdjacentDropLayerFactory]::DROP_LAYER_FACTORY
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


