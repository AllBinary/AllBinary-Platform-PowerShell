# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class MainFeatureFactory : JObject {
    [object] $FULL_SCREEN = $null
    [object] $TITLE_BAR = $null
    [object] $STATIC = $null
    [object] $LOAD_ONDEMAND = $null
    [object] $LOAD_ALL = $null
    static [object] $instance = $null

    static MainFeatureFactory() {
        [MainFeatureFactory]::instance = [MainFeatureFactory]::new().jinit_MainFeatureFactory_0()
    }

    [void] initFields_MainFeatureFactory() {
        $this.FULL_SCREEN = [Feature]::new().jinit_Feature_1('Full Screen')
        $this.TITLE_BAR = [Feature]::new().jinit_Feature_1('Title Bar')
        $this.STATIC = [Feature]::new().jinit_Feature_1('Static Dependent Feature')
        $this.LOAD_ONDEMAND = [Feature]::new().jinit_Feature_1('Load OnDemand')
        $this.LOAD_ALL = [Feature]::new().jinit_Feature_1('Load All')
    }

    [object] jinit_MainFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MainFeatureFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [MainFeatureFactory]::instance
        return $null
    }
}


