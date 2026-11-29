# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class ModifierOpenGLESImageProcessor : OpenGLESImageProcessor {
    static [object] $instanceC = $null

    static ModifierOpenGLESImageProcessor() {
        [ModifierOpenGLESImageProcessor]::instanceC = [ModifierOpenGLESImageProcessor]::new().jinit_ModifierOpenGLESImageProcessor_0()
    }

    [void] initFields_ModifierOpenGLESImageProcessor() {
    }

    [object] jinit_ModifierOpenGLESImageProcessor_0() {
        $this.jinit_OpenGLESImageProcessor_0()
        $this.initFields_ModifierOpenGLESImageProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [ModifierOpenGLESImageProcessor]::instanceC
        return $null
    }
    [void] colorMask_5($gl, $red, $green, $blue, $alpha) {
        $gl.glColor4f_4($red, $green, $blue, $alpha)
    }
}


