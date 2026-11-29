# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class TouchFeatureFactory : JObject {
    [object] $TOUCH_ENABLED = $null
    [object] $SHOW_SCREEN_BUTTONS = $null
    [object] $AUTO_HIDE_SHOW_SCREEN_BUTTONS = $null
    [object] $HIDE_SCREEN_BUTTONS = $null
    static [object] $instance = $null

    static TouchFeatureFactory() {
        [TouchFeatureFactory]::instance = [TouchFeatureFactory]::new().jinit_TouchFeatureFactory_0()
    }

    [void] initFields_TouchFeatureFactory() {
        $this.TOUCH_ENABLED = [TouchFeature]::new().jinit_TouchFeature_1('Touch Enabled')
        $this.SHOW_SCREEN_BUTTONS = [TouchFeature]::new().jinit_TouchFeature_1('Show')
        $this.AUTO_HIDE_SHOW_SCREEN_BUTTONS = [TouchFeature]::new().jinit_TouchFeature_1('Auto Hide (One Level)')
        $this.HIDE_SCREEN_BUTTONS = [TouchFeature]::new().jinit_TouchFeature_1('Hide')
    }
    static [object] getInstance_0() {
        return [TouchFeatureFactory]::instance
        return $null
    }
    [object] jinit_TouchFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchFeatureFactory()
        return $this
    }
}


