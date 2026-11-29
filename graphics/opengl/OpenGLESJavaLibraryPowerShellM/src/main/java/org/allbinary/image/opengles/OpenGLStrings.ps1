# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLStrings : JObject {
    [object] $GL_ERROR_LABEL = $null
    [object] $SET = $null
    static [object] $instance = $null

    static OpenGLStrings() {
        [OpenGLStrings]::instance = [OpenGLStrings]::new().jinit_OpenGLStrings_0()
    }

    [void] initFields_OpenGLStrings() {
        $this.GL_ERROR_LABEL = 'GLError: '
        $this.SET = 'set(GL10)'
    }

    [object] jinit_OpenGLStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLStrings]::instance
        return $null
    }
}


