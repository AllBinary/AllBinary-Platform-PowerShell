# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImageProcessor : JObject {
    static [object] $instance = $null

    static OpenGLESImageProcessor() {
        [OpenGLESImageProcessor]::instance = [OpenGLESImageProcessor]::new().jinit_OpenGLESImageProcessor_0()
    }

    [void] initFields_OpenGLESImageProcessor() {
    }

    [object] jinit_OpenGLESImageProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESImageProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLESImageProcessor]::instance
        return $null
    }
    [void] translate_3($gl, $translateX, $translateY) {
        $gl.glTranslatef_3($translateX, $translateY, 0)
    }
    [void] rotate_2($gl, $angle) {
        $gl.glRotatef_4((-$angle), 0, 0, 1)
    }
    [void] scale_3($gl, $scaleX, $scaleY) {
        $gl.glScalef_3($scaleX, $scaleY, 1)
    }
    [void] colorMask_5($gl, $red, $green, $blue, $alpha) {
    }
}


