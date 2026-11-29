# Generated Code Do Not Modify
# package org.platform.opengl

class OpenGLGLUUtils : JObject {
    static [object] $instance = $null

    static OpenGLGLUUtils() {
        [OpenGLGLUUtils]::instance = [OpenGLGLUUtils]::new().jinit_OpenGLGLUUtils_0()
    }

    [void] initFields_OpenGLGLUUtils() {
    }

    [object] jinit_OpenGLGLUUtils_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLGLUUtils()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLGLUUtils]::instance
        return $null
    }
    [object] makeByteBuffer_2($bmp, $flip) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] texImage2D_8([object]$gl, [string]$glVersion, [int]$target, [int]$level, [bool]$generateMipMap, [object]$openGLESImage, [int]$border, [bool]$flip) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] texImage2D_8([object]$gl, [string]$glVersion, [int]$target, [int]$level, [bool]$generateMipMap, [object]$bitmap, [int]$border, [bool]$flip) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


