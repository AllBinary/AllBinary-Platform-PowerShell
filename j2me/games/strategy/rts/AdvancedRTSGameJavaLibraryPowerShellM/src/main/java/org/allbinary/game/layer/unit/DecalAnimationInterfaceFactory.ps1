# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class DecalAnimationInterfaceFactory : JObject {
    static [object] $instance = $null

    static DecalAnimationInterfaceFactory() {
        [DecalAnimationInterfaceFactory]::instance = [DecalAnimationInterfaceFactory]::new().jinit_DecalAnimationInterfaceFactory_0()
    }

    [void] initFields_DecalAnimationInterfaceFactory() {
    }

    [object] jinit_DecalAnimationInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DecalAnimationInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [DecalAnimationInterfaceFactory]::instance
        return $null
    }
    [object] getAnimationFactory_2($basicGameResources, $basicColor) {
        $animationInterfaceFactoryInterface = $null
        if (([JR]::eq($basicColor, [BasicColorFactory]::getInstance_0().RED))) {
            $animationInterfaceFactoryInterface = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1($basicGameResources.RESOURCE)
        } else {
            $animationInterfaceFactoryInterface = [NullRotationAnimationFactory]::getFactoryInstance_0()
        }
        return $animationInterfaceFactoryInterface
        return $null
    }
}


