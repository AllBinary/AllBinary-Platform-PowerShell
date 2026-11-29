# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchScreenFactory : JObject {
    [object] $multiTouch = $false
    [object] $touch = $false
    [object] $touchScreenType = $null
    static [object] $SINGLETON = $null

    static TouchScreenFactory() {
        [TouchScreenFactory]::SINGLETON = [TouchScreenFactory]::new().jinit_TouchScreenFactory_0()
    }

    [void] initFields_TouchScreenFactory() {
        $this.touchScreenType = [TouchScreenTypesFactory]::getInstance_0().NOTOUCH
    }
    [object] jinit_TouchScreenFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchScreenFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TouchScreenFactory]::SINGLETON
        return $null
    }
    [object] isMultiTouch_0() {
        return $this.multiTouch
        return $null
    }
    [void] setTouch_1($touch_l) {
    }
    [object] isTouch_0() {
        return $this.touch
        return $null
    }
    [object] getTouchScreenType_0() {
        return $this.touchScreenType
        return $null
    }
}


