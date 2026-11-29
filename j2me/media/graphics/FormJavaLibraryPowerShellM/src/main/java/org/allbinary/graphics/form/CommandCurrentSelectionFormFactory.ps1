# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class CommandCurrentSelectionFormFactory : JObject {

    [void] initFields_CommandCurrentSelectionFormFactory() {
    }

    [object] jinit_CommandCurrentSelectionFormFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommandCurrentSelectionFormFactory()
        return $this
    }
    static [object] getInstance_8($title, $items, $rectangle, $formType, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor) {
        if ([Features]::getInstance_0().isFeature_1([TouchFeatureFactory]::getInstance_0().TOUCH_ENABLED)) {
            $scrollSelectionForm = [CommandCurrentSelectionForm]::new().jinit_CommandCurrentSelectionForm_6($title, $items, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor)
            $scrollSelectionForm.init_2($rectangle, $formType)
            return $scrollSelectionForm
        } else {
            return [ScrollSelectionFormNoneFactory]::getInstance_0()
        }
        return $null
    }
}


