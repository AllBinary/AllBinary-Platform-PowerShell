# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImageProperties : JObject {
    [object] $textureID = 0
    [object] $scaleX = 0.0
    [object] $scaleY = 0.0
    [object] $scaleX2 = 0.0
    [object] $scaleY2 = 0.0
    [object] $angle = 0
    [object] $redf = 0.0
    [object] $greenf = 0.0
    [object] $bluef = 0.0
    [object] $alphaf = 0.0

    [void] initFields_OpenGLESImageProperties() {
        $this.textureID = [JR]::i32(-1)
        $this.scaleX = [JR]::f32(1.0)
        $this.scaleY = [JR]::f32(1.0)
        $this.scaleX2 = [JR]::f32(1.0)
        $this.scaleY2 = [JR]::f32(1.0)
        $this.redf = [JR]::f32(1.0)
        $this.greenf = [JR]::f32(1.0)
        $this.bluef = [JR]::f32(1.0)
        $this.alphaf = [JR]::f32(1.0)
    }

    [object] jinit_OpenGLESImageProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESImageProperties()
        return $this
    }
}


