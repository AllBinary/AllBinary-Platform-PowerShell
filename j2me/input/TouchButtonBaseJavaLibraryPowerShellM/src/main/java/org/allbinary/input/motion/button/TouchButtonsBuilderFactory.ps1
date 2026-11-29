# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonsBuilderFactory : JObject {
    static [object] $NO_TOUCH_BUTTON_BUILDER_FACTORY = $null

    static TouchButtonsBuilderFactory() {
        [TouchButtonsBuilderFactory]::NO_TOUCH_BUTTON_BUILDER_FACTORY = [TouchButtonsBuilderFactory]::new().jinit_TouchButtonsBuilderFactory_0()
    }

    [void] initFields_TouchButtonsBuilderFactory() {
    }

    [object] jinit_TouchButtonsBuilderFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchButtonsBuilderFactory()
        return $this
    }
    [object] getInstance_0() {
        return [NoButtonsTouchInputFactory]::getInstance_0()
        return $null
    }
}


