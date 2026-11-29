# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class InputFeatureFactory : JObject {
    [object] $REMOVE_DUPLICATE_KEY_PRESSES = $null
    [object] $INPUT_MAPPING = $null
    [object] $MULTI_KEY_PRESS = $null
    [object] $SINGLE_KEY_REPEAT_PRESS = $null
    [object] $SINGLE_KEY_PRESS = $null
    static [object] $instance = $null

    static InputFeatureFactory() {
        [InputFeatureFactory]::instance = [InputFeatureFactory]::new().jinit_InputFeatureFactory_0()
    }

    [void] initFields_InputFeatureFactory() {
        $this.REMOVE_DUPLICATE_KEY_PRESSES = [InputFeature]::new().jinit_InputFeature_1('Remove Duplicate Key Presses')
        $this.INPUT_MAPPING = [InputFeature]::new().jinit_InputFeature_1('Input Mapping')
        $this.MULTI_KEY_PRESS = [InputFeature]::new().jinit_InputFeature_1('Multi Key Press')
        $this.SINGLE_KEY_REPEAT_PRESS = [InputFeature]::new().jinit_InputFeature_1('Single Key Repeat Press')
        $this.SINGLE_KEY_PRESS = [InputFeature]::new().jinit_InputFeature_1('Single Key Press')
    }
    static [object] getInstance_0() {
        return [InputFeatureFactory]::instance
        return $null
    }
    [object] jinit_InputFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputFeatureFactory()
        return $this
    }
    [object] isSingleKeyProcessing_0() {
        $features = [Features]::getInstance_0()
        if (($features.isFeature_1($this.SINGLE_KEY_REPEAT_PRESS) -or $features.isFeature_1($this.SINGLE_KEY_PRESS))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


