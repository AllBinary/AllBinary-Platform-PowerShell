# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchScreenTypeFactory : JObject {
    static [object] $instance = $null

    static TouchScreenTypeFactory() {
        [TouchScreenTypeFactory]::instance = [TouchScreenTypeFactory]::new().jinit_TouchScreenTypeFactory_0()
    }

    [void] initFields_TouchScreenTypeFactory() {
    }
    static [object] getInstance_0() {
        return [TouchScreenTypeFactory]::instance
        return $null
    }
    [object] jinit_TouchScreenTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchScreenTypeFactory()
        $touchScreenFactory = [TouchScreenFactory]::getInstance_0()
        $touchScreenFactory.setTouch_1($false)
        return $this
    }
}


