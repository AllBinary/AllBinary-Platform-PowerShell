# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class AboutPaintableFactory : JObject {
    [object] $paintableArray = $null
    static [object] $instance = $null

    static AboutPaintableFactory() {
        [AboutPaintableFactory]::instance = [AboutPaintableFactory]::new().jinit_AboutPaintableFactory_0()
    }

    [void] initFields_AboutPaintableFactory() {
        $this.paintableArray = [object[]]@(,([NullPaintable]::getInstance_0()))
    }

    [object] jinit_AboutPaintableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AboutPaintableFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AboutPaintableFactory]::instance
        return $null
    }
}


