# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class StatePaintableFactory : JObject {
    static [object] $instance = $null

    static StatePaintableFactory() {
        [StatePaintableFactory]::instance = [StatePaintable]::new().jinit_StatePaintable_0()
    }

    [void] initFields_StatePaintableFactory() {
    }

    [object] jinit_StatePaintableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StatePaintableFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [StatePaintableFactory]::instance
        return $null
    }
}


