# Generated Code Do Not Modify
# package org.allbinary.graphics

class GraphicsStrings : JObject {
    [object] $ANIMATION = $null
    [object] $ANGLE = $null
    [object] $MOVEMENT_ANGLE = $null
    [object] $ROTATION = $null
    [object] $OPACITY = $null
    [object] $HTML = $null
    [object] $WIDTH = $null
    [object] $HEIGHT = $null
    static [object] $instance = $null

    static GraphicsStrings() {
        [GraphicsStrings]::instance = [GraphicsStrings]::new().jinit_GraphicsStrings_0()
    }

    [void] initFields_GraphicsStrings() {
        $this.ANIMATION = 'animation'
        $this.ANGLE = 'angle'
        $this.MOVEMENT_ANGLE = 'movement_angle'
        $this.ROTATION = 'rotation'
        $this.OPACITY = 'opacity'
        $this.HTML = 'HTML'
        $this.WIDTH = 'width'
        $this.HEIGHT = 'height'
    }

    [object] jinit_GraphicsStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_GraphicsStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [GraphicsStrings]::instance
        return $null
    }
}


