# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup

class FallingPickupLayerFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryLayerFactoryInterface '

    [void] initFields_FallingPickupLayerFactory() {
    }

    [object] jinit_FallingPickupLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FallingPickupLayerFactory()
        return $this
    }
    [object] getInstance_0() {
        return [FallingPickupLayer]::new().jinit_FallingPickupLayer_1([RemoteInfo]::REMOTE_INFO)
        return $null
    }
}


