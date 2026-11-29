# Generated Code Do Not Modify
# package org.allbinary.game.input

class SelectRTSLayerVisitorFactory : JObject {
    static [string] $jinterfaces = ' SelectRTSLayerVisitorFactoryInterface '
    static [object] $instance = $null

    static SelectRTSLayerVisitorFactory() {
        [SelectRTSLayerVisitorFactory]::instance = [SelectRTSLayerVisitorFactory]::new().jinit_SelectRTSLayerVisitorFactory_0()
    }

    [void] initFields_SelectRTSLayerVisitorFactory() {
    }
    static [object] getInstance_0() {
        return [SelectRTSLayerVisitorFactory]::instance
        return $null
    }
    [object] jinit_SelectRTSLayerVisitorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SelectRTSLayerVisitorFactory()
        return $this
    }
    [object] create_1($selectedRTSLayersPlayerGameInput) {
        return [SelectRTSLayerVisitor]::new().jinit_SelectRTSLayerVisitor_0()
        return $null
    }
}


