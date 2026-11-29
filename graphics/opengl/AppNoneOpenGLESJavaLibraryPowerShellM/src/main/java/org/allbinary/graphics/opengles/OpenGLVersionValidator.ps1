# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLVersionValidator : JObject {
    [object] $EGL_CONTEXT_CLIENT_VERSION_VALUE = 0
    static [object] $instance = $null

    static OpenGLVersionValidator() {
        [OpenGLVersionValidator]::instance = [OpenGLVersionValidator]::new().jinit_OpenGLVersionValidator_0()
    }

    [void] initFields_OpenGLVersionValidator() {
        $this.EGL_CONTEXT_CLIENT_VERSION_VALUE = [JR]::i32(-1)
    }

    [object] jinit_OpenGLVersionValidator_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLVersionValidator()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLVersionValidator]::instance
        return $null
    }
    [object] isGL31OrHigher_0() {
        return $false
        return $null
    }
    [object] isAvailable_1($glVersionRequired) {
        return $false
        return $null
    }
    [void] setShaderComposite_2($shaderComposite, $anyType) {
    }
}


