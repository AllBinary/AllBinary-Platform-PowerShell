# Generated Code Do Not Modify
# package org.allbinary.device

class OpenGLESGraphics : Graphics {
    static [string] $jinterfaces = ' OpenGLSurfaceChangedInterface GraphicsInterface '
    [object] $commonStrings = $null
    [object] $gl = $null

    [void] initFields_OpenGLESGraphics() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.gl = [NullGL10]::NULL_GL10
    }
    [object] jinit_OpenGLESGraphics_0() {
        $this.jinit_Graphics_0()
        $this.initFields_OpenGLESGraphics()
        return $this
    }
    [void] updateGL_1($gl_l) {
    }
    [void] set_1($gl_l) {
    }
    [void] init_0() {
    }
    [void] update_0() {
    }
    [void] setOrthoginalMode_0() {
    }
    [void] setCameraMode_0() {
    }
    [object] getGl10_0() {
        return $this.gl
        return $null
    }
    [void] setFontDebug_2($font, $fontDebug) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


