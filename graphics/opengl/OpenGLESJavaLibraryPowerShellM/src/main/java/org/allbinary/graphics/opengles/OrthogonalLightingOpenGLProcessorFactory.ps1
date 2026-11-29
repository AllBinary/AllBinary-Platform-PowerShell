# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OrthogonalLightingOpenGLProcessorFactory : JObject {
    [object] $sceneLightingOrthogonalModeOpenGLProcessor = $null
    [object] $sceneLightsOrthogonalModeOpenGLProcessor = $null
    static [object] $instance = $null

    static OrthogonalLightingOpenGLProcessorFactory() {
        [OrthogonalLightingOpenGLProcessorFactory]::instance = [OrthogonalLightingOpenGLProcessorFactory]::new().jinit_OrthogonalLightingOpenGLProcessorFactory_0()
    }

    [void] initFields_OrthogonalLightingOpenGLProcessorFactory() {
        $this.sceneLightingOrthogonalModeOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.sceneLightsOrthogonalModeOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
    }

    [object] jinit_OrthogonalLightingOpenGLProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrthogonalLightingOpenGLProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OrthogonalLightingOpenGLProcessorFactory]::instance
        return $null
    }
}


