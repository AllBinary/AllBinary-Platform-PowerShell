# Generated Code Do Not Modify
# package org.allbinary.layer

class NullLayer : Layer {
    static [object] $instance = $null

    static NullLayer() {
        [NullLayer]::instance = [NullLayer]::new().jinit_NullLayer_0()
    }

    [void] initFields_NullLayer() {
    }
    static [object] getInstance_0() {
        return [NullLayer]::instance
        return $null
    }
    [object] jinit_NullLayer_0() {
        $this.jinit_Layer_2(0, 0)
        $this.initFields_NullLayer()
        return $this
    }
    [void] paint_1($graphics) {
    }
}


