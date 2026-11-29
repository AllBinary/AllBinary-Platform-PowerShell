# Generated Code Do Not Modify
# package org.allbinary.game.input

class SelectAdvancedRTSLayerVisitorFactory : JObject {
    static [string] $jinterfaces = ' SelectRTSLayerVisitorFactoryInterface '
    static [object] $instance = $null

    static SelectAdvancedRTSLayerVisitorFactory() {
        [SelectAdvancedRTSLayerVisitorFactory]::instance = [SelectAdvancedRTSLayerVisitorFactory]::new().jinit_SelectAdvancedRTSLayerVisitorFactory_0()
    }

    [void] initFields_SelectAdvancedRTSLayerVisitorFactory() {
    }
    static [object] getInstance_0() {
        return [SelectAdvancedRTSLayerVisitorFactory]::instance
        return $null
    }
    [object] jinit_SelectAdvancedRTSLayerVisitorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SelectAdvancedRTSLayerVisitorFactory()
        return $this
    }
    [object] create_1($selectedRTSLayersPlayerGameInput) {
        return [SelectAdvancedRTSLayerVisitor]::new().jinit_SelectAdvancedRTSLayerVisitor_1($selectedRTSLayersPlayerGameInput)
        return $null
    }
}


