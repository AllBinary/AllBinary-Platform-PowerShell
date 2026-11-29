# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickedUpLayerTypeFactory : JObject {
    [object] $NONE = $null
    [object] $BEAM = $null
    [object] $MINE = $null
    [object] $PROJECTILE = $null
    [object] $ENHANCEMENT = $null
    [object] $MORPH = $null
    [object] $PART = $null
    [object] $HEAL = $null
    [object] $LIFE = $null
    [object] $POINTS = $null
    static [object] $instance = $null

    static PickedUpLayerTypeFactory() {
        [PickedUpLayerTypeFactory]::instance = [PickedUpLayerTypeFactory]::new().jinit_PickedUpLayerTypeFactory_0()
    }

    [void] initFields_PickedUpLayerTypeFactory() {
        $this.NONE = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1([StringUtil]::getInstance_0().NULL_STRING)
        $this.BEAM = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('BEAM')
        $this.MINE = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('MINE')
        $this.PROJECTILE = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('PROJECTILE')
        $this.ENHANCEMENT = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Enhancement')
        $this.MORPH = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Morph')
        $this.PART = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Part')
        $this.HEAL = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Heal')
        $this.LIFE = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Life')
        $this.POINTS = [PickedUpLayerType]::new().jinit_PickedUpLayerType_1('Points')
    }

    [object] jinit_PickedUpLayerTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PickedUpLayerTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PickedUpLayerTypeFactory]::instance
        return $null
    }
}


