# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class Unit3DecalGameResources : BasicGameResources {
    static [object] $instance = $null

    static Unit3DecalGameResources() {
        [Unit3DecalGameResources]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_Unit3DecalGameResources() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([Unit3DecalGameResources]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [Unit3DecalGameResources]::instance = [Unit3DecalGameResources]::new().jinit_Unit3DecalGameResources_0()
        }
        return [Unit3DecalGameResources]::instance
        return $null
    }
    [object] jinit_Unit3DecalGameResources_0() {
        $this.jinit_BasicGameResources_0()
        $this.initFields_Unit3DecalGameResources()
        $ROOT = '/unit_decal'
        $SMALL = '_40_by_40.png'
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


