# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class NullOpenGLProcessorFactory : JObject {
    static [object] $instance = $null

    static NullOpenGLProcessorFactory() {
        [NullOpenGLProcessorFactory]::instance = [OpenGLProcessor]::new().jinit_OpenGLProcessor_0()
    }

    [void] initFields_NullOpenGLProcessorFactory() {
    }

    [object] jinit_NullOpenGLProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullOpenGLProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NullOpenGLProcessorFactory]::instance
        return $null
    }
}


