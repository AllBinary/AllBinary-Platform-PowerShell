# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class Unit2DecalGameResources : BasicGameResources {
    static [object] $instance = $null

    static Unit2DecalGameResources() {
        [Unit2DecalGameResources]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_Unit2DecalGameResources() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([Unit2DecalGameResources]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [Unit2DecalGameResources]::instance = [Unit2DecalGameResources]::new().jinit_Unit2DecalGameResources_0()
        }
        return [Unit2DecalGameResources]::instance
        return $null
    }
    [object] jinit_Unit2DecalGameResources_0() {
        $this.jinit_BasicGameResources_0()
        $this.initFields_Unit2DecalGameResources()
        $ROOT = '/unit_decal'
        $SMALL = '_30_by_30.png'
        $MEDIUM = $SMALL
        $SIZE_FOUR = $SMALL
        $SIZE_FIVE = $SMALL
        $SIZE_SIX = $SMALL
        $SIZE = [object[]]@($SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX)
        ([BasicGameResources]$this).init_2($ROOT, $SIZE)
        return $this
    }
    [void] append_2($ROOT, $sizeString) {
        ([BasicGameResources]$this).append_2($ROOT, $sizeString)
    }
    [object] getString_0() {
        if ([AndroidUtil]::isAndroid_0()) {
            return [GameGraphicsResourceUtil]::getInstance_0().getStringForFeature_1([GraphicsFeatureFactory]::getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS)
        } else {
            return ([BasicGameResources]$this).getString_0()
        }
        return $null
    }
}


