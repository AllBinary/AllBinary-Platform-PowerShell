# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLVUtil : OpenGLVUtilBase {
    static [object] $instance = $null

    static OpenGLVUtil() {
        [OpenGLVUtil]::instance = [OpenGLVUtil]::new().jinit_OpenGLVUtil_0()
    }

    [void] initFields_OpenGLVUtil() {
    }

    [object] jinit_OpenGLVUtil_0() {
        $this.jinit_OpenGLVUtilBase_0()
        $this.initFields_OpenGLVUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLVUtil]::instance
        return $null
    }
}


