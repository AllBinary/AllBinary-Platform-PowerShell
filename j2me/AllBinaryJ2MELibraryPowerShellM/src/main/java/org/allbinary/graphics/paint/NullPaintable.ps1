# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class NullPaintable : Paintable {
    static [object] $SINGLETON = $null

    static NullPaintable() {
        [NullPaintable]::SINGLETON = [NullPaintable]::new().jinit_NullPaintable_0()
    }

    [void] initFields_NullPaintable() {
    }
    [object] jinit_NullPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_NullPaintable()
        return $this
    }
    static [object] getInstance_0() {
        return [NullPaintable]::SINGLETON
        return $null
    }
}


