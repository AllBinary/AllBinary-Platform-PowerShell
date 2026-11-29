# Generated Code Do Not Modify
# package org.allbinary.game.resource

class FeatureResourceInitializationUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static FeatureResourceInitializationUtil() {
        [FeatureResourceInitializationUtil]::instance = [FeatureResourceInitializationUtil]::new().jinit_FeatureResourceInitializationUtil_0()
    }

    [void] initFields_FeatureResourceInitializationUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_FeatureResourceInitializationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FeatureResourceInitializationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [FeatureResourceInitializationUtil]::instance
        return $null
    }
    [void] init_1($level) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.INIT)
        $featuredResourceFactory = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0()
        $featuredResourceFactory.init_1($level)
        [FeaturedResourceRelativeRelationshipFactory]::getInstance_0().init_1($level)
    }
}


