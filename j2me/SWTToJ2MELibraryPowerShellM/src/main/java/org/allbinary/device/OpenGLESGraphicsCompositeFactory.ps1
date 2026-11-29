# Generated Code Do Not Modify
# package org.allbinary.device

class OpenGLESGraphicsCompositeFactory : JObject {
    [object] $openGLESGraphicsFactory = $null
    static [object] $instance = $null

    static OpenGLESGraphicsCompositeFactory() {
        [OpenGLESGraphicsCompositeFactory]::instance = [OpenGLESGraphicsCompositeFactory]::new().jinit_OpenGLESGraphicsCompositeFactory_0()
    }

    [void] initFields_OpenGLESGraphicsCompositeFactory() {
        $this.openGLESGraphicsFactory = [OpenGLESGraphicsFactory]::new().jinit_OpenGLESGraphicsFactory_0()
    }

    [object] jinit_OpenGLESGraphicsCompositeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESGraphicsCompositeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLESGraphicsCompositeFactory]::instance
        return $null
    }
    [void] set_1($openGLESGraphicsFactory_l) {
        $this.openGLESGraphicsFactory = $openGLESGraphicsFactory_l
    }
    [object] get_0() {
        return $this.openGLESGraphicsFactory
        return $null
    }
}


