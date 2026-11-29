# Generated Code Do Not Modify
# package org.allbinary.graphics

class Anchor : JObject {
    static [object] $TOP_LEFT = 0

    static Anchor() {
        [Anchor]::TOP_LEFT = ([Graphics]::TOP -band [Graphics]::LEFT)
    }

    [void] initFields_Anchor() {
    }

    [object] jinit_Anchor_0() {
        $this.jinit_JObject_0()
        $this.initFields_Anchor()
        return $this
    }
}


