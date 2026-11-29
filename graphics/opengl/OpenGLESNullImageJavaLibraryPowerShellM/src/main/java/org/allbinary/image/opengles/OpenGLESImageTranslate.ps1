# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImageTranslate : JObject {
    static [object] $instance = $null

    static OpenGLESImageTranslate() {
        [OpenGLESImageTranslate]::instance = [OpenGLESImageTranslate]::new().jinit_OpenGLESImageTranslate_0()
    }

    [void] initFields_OpenGLESImageTranslate() {
    }

    [object] jinit_OpenGLESImageTranslate_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESImageTranslate()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLESImageTranslate]::instance
        return $null
    }
    [void] translate_4($gl, $openGLESImage, $x, $y) {
        $openGLESImage.imageProcessor.translate_3($gl, $x, $y)
    }
    [void] translate2_2($gl, $openGLESImage) {
    }
}


