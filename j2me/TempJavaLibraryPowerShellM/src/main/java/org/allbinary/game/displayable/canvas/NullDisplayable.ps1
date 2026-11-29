# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class NullDisplayable : Canvas {
    static [object] $SINGLETON = $null

    static NullDisplayable() {
        [NullDisplayable]::SINGLETON = [NullDisplayable]::new().jinit_NullDisplayable_0()
    }

    [void] initFields_NullDisplayable() {
    }
    static [object] getInstance_0() {
        return [NullDisplayable]::SINGLETON
        return $null
    }
    [object] jinit_NullDisplayable_0() {
        $this.jinit_Canvas_0()
        $this.initFields_NullDisplayable()
        return $this
    }
    [void] paint_1($graphics) {
    }
}


