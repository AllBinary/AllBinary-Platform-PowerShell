# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer

class RendererStrings : JObject {
    [object] $ON_SURFACE_CREATED = $null
    [object] $ON_SURFACE_CHANGED = $null
    [object] $ON_DRAW_FRAME = $null
    [object] $ON_DRAW_FRAME_THREED = $null
    [object] $ON_DRAW_FRAME_2D = $null
    static [object] $instance = $null

    static RendererStrings() {
        [RendererStrings]::instance = [RendererStrings]::new().jinit_RendererStrings_0()
    }

    [void] initFields_RendererStrings() {
        $this.ON_SURFACE_CREATED = 'onSurfaceCreated'
        $this.ON_SURFACE_CHANGED = 'onSurfaceChanged'
        $this.ON_DRAW_FRAME = 'onDrawFrame'
        $this.ON_DRAW_FRAME_THREED = 'onDrawFrameThreed'
        $this.ON_DRAW_FRAME_2D = 'onDrawFrame2d'
    }

    [object] jinit_RendererStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_RendererStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [RendererStrings]::instance
        return $null
    }
}


