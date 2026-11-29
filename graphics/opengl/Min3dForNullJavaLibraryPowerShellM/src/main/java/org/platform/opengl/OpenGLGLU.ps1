# Generated Code Do Not Modify
# package org.platform.opengl

class OpenGLGLU : JObject {
    static [object] $instance = $null

    static OpenGLGLU() {
        [OpenGLGLU]::instance = [OpenGLGLU]::new().jinit_OpenGLGLU_0()
    }

    [void] initFields_OpenGLGLU() {
    }

    [object] jinit_OpenGLGLU_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLGLU()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLGLU]::instance
        return $null
    }
    [void] gluLookAt_10($gl, $eyeX, $eyeY, $eyeZ, $centerX, $centerY, $centerZ, $upX, $upY, $upZ) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] gluProject_12($gl, $objX, $objY, $objZ, $model, $modelOffset, $project, $projectOffset, $view, $viewOffset, $win, $winOffset) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] gluUnProject_12($gl, $winX, $winY, $winZ, $model, $modelOffset, $project, $projectOffset, $view, $viewOffset, $obj, $objOffset) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] glFrustumf_7($gl, $lt, $rt, $btm, $top, $zNear, $zFar) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


