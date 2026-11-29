# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine

class MineLayerFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryLayerFactoryInterface '
    [object] $viewPositionFactoryInterface = $null

    [void] initFields_MineLayerFactory() {
    }
    [object] jinit_MineLayerFactory_1($viewPositionFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_MineLayerFactory()
        $this.viewPositionFactoryInterface = $viewPositionFactoryInterface_l
        return $this
    }
    [object] getInstance_0() {
        return [MineLayer]::new().jinit_MineLayer_1($this.viewPositionFactoryInterface.getInstance_0())
        return $null
    }
}


