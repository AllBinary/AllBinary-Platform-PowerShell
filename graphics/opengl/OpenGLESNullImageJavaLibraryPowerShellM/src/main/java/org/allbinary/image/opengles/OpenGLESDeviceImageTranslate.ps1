# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESDeviceImageTranslate : OpenGLESImageTranslate {
    [object] $translateX = 0.0
    [object] $translateY = 0.0
    [object] $translateX2 = 0.0
    [object] $translateY2 = 0.0

    [void] initFields_OpenGLESDeviceImageTranslate() {
        $this.translateX = [JR]::f32(0.0)
        $this.translateY = [JR]::f32(0.0)
        $this.translateX2 = [JR]::f32(0.0)
        $this.translateY2 = [JR]::f32(0.0)
    }

    [object] jinit_OpenGLESDeviceImageTranslate_0() {
        $this.jinit_OpenGLESImageTranslate_0()
        $this.initFields_OpenGLESDeviceImageTranslate()
        return $this
    }
    [void] translate_4($gl, $openGLESImage, $x, $y) {
        $openGLESImage.imageProcessor.translate_3($gl, [JR]::f32($this.translateX + ([JR]::f32($openGLESImage.openGLESImageProperties.scaleX * $x))), [JR]::f32($this.translateY + ([JR]::f32($openGLESImage.openGLESImageProperties.scaleY * $y))))
    }
    [void] translate2_2($gl, $openGLESImage) {
        $openGLESImage.imageProcessor.translate_3($gl, $this.translateX2, $this.translateY2)
    }
}


