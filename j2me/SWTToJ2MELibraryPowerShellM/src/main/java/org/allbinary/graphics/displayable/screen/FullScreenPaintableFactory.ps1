# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class FullScreenPaintableFactory : JObject {
    [object] $paintable = $null
    static [object] $instance = $null

    static FullScreenPaintableFactory() {
        [FullScreenPaintableFactory]::instance = [FullScreenPaintableFactory]::new().jinit_FullScreenPaintableFactory_0()
    }

    [void] initFields_FullScreenPaintableFactory() {
        $this.paintable = [FullScreenPaintable]::getInstance_0()
    }

    [object] jinit_FullScreenPaintableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FullScreenPaintableFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FullScreenPaintableFactory]::instance
        return $null
    }
}


