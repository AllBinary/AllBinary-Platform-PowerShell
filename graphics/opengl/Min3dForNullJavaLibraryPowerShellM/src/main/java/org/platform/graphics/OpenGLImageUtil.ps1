# Generated Code Do Not Modify
# package org.platform.graphics

class OpenGLImageUtil : OpenGLImageUtilBase {
    static [object] $instance = $null

    static OpenGLImageUtil() {
        [OpenGLImageUtil]::instance = [OpenGLImageUtil]::new().jinit_OpenGLImageUtil_0()
    }

    [void] initFields_OpenGLImageUtil() {
    }

    [object] jinit_OpenGLImageUtil_0() {
        $this.jinit_OpenGLImageUtilBase_0()
        $this.initFields_OpenGLImageUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLImageUtil]::instance
        return $null
    }
}


