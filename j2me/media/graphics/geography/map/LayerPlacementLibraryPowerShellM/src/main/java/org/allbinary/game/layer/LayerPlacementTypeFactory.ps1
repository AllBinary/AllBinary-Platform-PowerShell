# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LayerPlacementTypeFactory : JObject {
    [object] $MAP = $null
    [object] $LEFT = $null
    [object] $DOWN = $null
    [object] $UP = $null
    [object] $RIGHT = $null
    static [object] $instance = $null

    static LayerPlacementTypeFactory() {
        [LayerPlacementTypeFactory]::instance = [LayerPlacementTypeFactory]::new().jinit_LayerPlacementTypeFactory_0()
    }

    [void] initFields_LayerPlacementTypeFactory() {
        $this.MAP = [LayerPlacementType]::new().jinit_LayerPlacementType_1([JInteger]::MAX_VALUE)
        $this.LEFT = [LayerPlacementType]::new().jinit_LayerPlacementType_1([DirectionFactory]::getInstance_0().LEFT.getValue_0())
        $this.DOWN = [LayerPlacementType]::new().jinit_LayerPlacementType_1([DirectionFactory]::getInstance_0().DOWN.getValue_0())
        $this.UP = [LayerPlacementType]::new().jinit_LayerPlacementType_1([DirectionFactory]::getInstance_0().UP.getValue_0())
        $this.RIGHT = [LayerPlacementType]::new().jinit_LayerPlacementType_1([DirectionFactory]::getInstance_0().RIGHT.getValue_0())
    }

    [object] jinit_LayerPlacementTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerPlacementTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerPlacementTypeFactory]::instance
        return $null
    }
}


