# Generated Code Do Not Modify
# package org.allbinary.game.health

class HealthBarFactory : JObject {

    [void] initFields_HealthBarFactory() {
    }

    [object] jinit_HealthBarFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HealthBarFactory()
        return $this
    }
    [object] getInstance_4($layerInterface, $healthInterface, $location, $direction) {
        if ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0()) {
            $featuredAnimationInterfaceFactoryInterfaceFactory = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0()
            $healthBarAnimationInterfaceFactory = $featuredAnimationInterfaceFactoryInterfaceFactory.get_1([Health]::NAME)
            return [HealthBar]::new().jinit_HealthBar_4($layerInterface, $healthInterface, $healthBarAnimationInterfaceFactory.getInstanceByLocation_2($layerInterface, $location), $direction)
        } else {
            return [HealthBar]::new().jinit_HealthBar_4($layerInterface, $healthInterface, [HealthBarTwodAnimation]::new().jinit_HealthBarTwodAnimation_2($layerInterface, $location), $direction)
        }
        return $null
    }
}


