# Generated Code Do Not Modify
# package org.platform.opengl

class OpenGLTextureFactory : PlatformTextureBaseFactory {
    [object] $gluUtils = $null
    static [object] $instance = $null

    static OpenGLTextureFactory() {
        [OpenGLTextureFactory]::instance = [OpenGLTextureFactory]::new().jinit_OpenGLTextureFactory_0()
    }

    [void] initFields_OpenGLTextureFactory() {
        $this.gluUtils = [OpenGLGLUUtils]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [OpenGLTextureFactory]::instance
        return $null
    }
    [object] jinit_OpenGLTextureFactory_0() {
        $this.jinit_PlatformTextureBaseFactory_0()
        $this.initFields_OpenGLTextureFactory()
        return $this
    }
    [void] load_6($gl, $target, $level, $image, $border, $flip) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


