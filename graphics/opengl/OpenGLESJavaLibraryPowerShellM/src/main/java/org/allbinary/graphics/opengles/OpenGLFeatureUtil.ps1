# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLFeatureUtil : JObject {
    [object] $anyThreed = $false
    static [object] $instance = $null

    static OpenGLFeatureUtil() {
        [OpenGLFeatureUtil]::instance = [OpenGLFeatureUtil]::new().jinit_OpenGLFeatureUtil_0()
    }

    [void] initFields_OpenGLFeatureUtil() {
    }
    static [object] getInstance_0() {
        return [OpenGLFeatureUtil]::instance
        return $null
    }
    [object] jinit_OpenGLFeatureUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLFeatureUtil()
        $openGLConfiguration = [OpenGLConfiguration]::getInstance_0()
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $this.anyThreed = ($openGLConfiguration.isOpenGL_0() -and (($features.isFeature_1($openGLFeatureFactory.OPENGL_2D_AND_3D) -or $features.isFeature_1($openGLFeatureFactory.OPENGL_3D))))
        return $this
    }
    [object] isAnyThreed_0() {
        return $this.anyThreed
        return $null
    }
}


