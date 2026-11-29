# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchScreenTypesFactory : JObject {
    [object] $FINGER = $null
    [object] $NOTOUCH = $null
    [object] $STYLUS = $null
    [object] $UNDEFINED = $null
    static [object] $instance = $null

    static TouchScreenTypesFactory() {
        [TouchScreenTypesFactory]::instance = [TouchScreenTypesFactory]::new().jinit_TouchScreenTypesFactory_0()
    }

    [void] initFields_TouchScreenTypesFactory() {
        $this.FINGER = [TouchScreenType]::new().jinit_TouchScreenType_1('Finger')
        $this.NOTOUCH = [TouchScreenType]::new().jinit_TouchScreenType_1('No Touch')
        $this.STYLUS = [TouchScreenType]::new().jinit_TouchScreenType_1('Stylus')
        $this.UNDEFINED = [TouchScreenType]::new().jinit_TouchScreenType_1('Undefined')
    }

    [object] jinit_TouchScreenTypesFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchScreenTypesFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TouchScreenTypesFactory]::instance
        return $null
    }
}


