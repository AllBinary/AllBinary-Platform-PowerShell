# Generated Code Do Not Modify
# package org.allbinary.device

class OpenGLESNullGraphicsFactory : JObject {
    static [object] $instance = $null

    static OpenGLESNullGraphicsFactory() {
        [OpenGLESNullGraphicsFactory]::instance = [OpenGLESGraphics]::new().jinit_OpenGLESGraphics_0()
    }

    [void] initFields_OpenGLESNullGraphicsFactory() {
    }

    [object] jinit_OpenGLESNullGraphicsFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESNullGraphicsFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLESNullGraphicsFactory]::instance
        return $null
    }
}


