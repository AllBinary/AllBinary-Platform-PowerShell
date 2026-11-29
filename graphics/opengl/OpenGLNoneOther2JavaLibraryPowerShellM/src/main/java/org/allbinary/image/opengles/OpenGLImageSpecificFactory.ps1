# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLImageSpecificFactory : JObject {
    [object] $updating = $false
    static [object] $instance = $null

    static OpenGLImageSpecificFactory() {
        [OpenGLImageSpecificFactory]::instance = [OpenGLImageSpecificFactory]::new().jinit_OpenGLImageSpecificFactory_0()
    }

    [void] initFields_OpenGLImageSpecificFactory() {
        $this.updating = $false
    }

    [object] jinit_OpenGLImageSpecificFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLImageSpecificFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLImageSpecificFactory]::instance
        return $null
    }
}


