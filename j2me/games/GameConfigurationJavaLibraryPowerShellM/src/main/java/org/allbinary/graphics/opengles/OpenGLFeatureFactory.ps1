# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLFeatureFactory : JObject {
    [object] $OPENGL_OPTIONS = $null
    [object] $OPENGL = $null
    [object] $OPENGL_SURFACE_VIEW = $null
    [object] $OPENGL_2D = $null
    [object] $OPENGL_3D = $null
    [object] $OPENGL_2D_AND_3D = $null
    [object] $OPENGL_AUTO_SELECT = $null
    [object] $OPENGL_MINIMUM = $null
    [object] $OPENGL_AS_GAME_THREAD = $null
    [object] $OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = $null
    [object] $IMAGE_COLOR_DEPTH_4444 = $null
    [object] $IMAGE_COLOR_DEPTH_8888 = $null
    [object] $IMAGE_COLOR_DEPTH_565 = $null
    [object] $OPENGL_COLOR_DEPTH_4444 = $null
    [object] $OPENGL_COLOR_DEPTH_8888 = $null
    [object] $OPENGL_COLOR_DEPTH_565 = $null
    [object] $OPENGL_DRAW_TEXTURE = $null
    [object] $OPENGL_VERTEX_BUFFER_OBJECT = $null
    [object] $OPENGL_SIMPLE_OBJECT3D_PROCESSOR = $null
    [object] $OPENGL_COMPLEX_OBJECT3D_PROCESSOR = $null
    [object] $OPENGL_SIMPLE_TEXTURE_PROCESSOR = $null
    [object] $OPENGL_COMPLEX_TEXTURE_PROCESSOR = $null
    static [object] $instance = $null

    static OpenGLFeatureFactory() {
        [OpenGLFeatureFactory]::instance = [OpenGLFeatureFactory]::new().jinit_OpenGLFeatureFactory_0()
    }

    [void] initFields_OpenGLFeatureFactory() {
        $this.OPENGL_OPTIONS = [OpenGLFeature]::new().jinit_OpenGLFeature_1('OpenGL Options')
        $this.OPENGL = [OpenGLFeature]::new().jinit_OpenGLFeature_1('OpenGL')
        $this.OPENGL_SURFACE_VIEW = [OpenGLFeature]::new().jinit_OpenGLFeature_1('GLSurfaceView')
        $this.OPENGL_2D = [OpenGLFeature]::new().jinit_OpenGLFeature_1('OpenGL 2D')
        $this.OPENGL_3D = [OpenGLFeature]::new().jinit_OpenGLFeature_1('OpenGL 3D')
        $this.OPENGL_2D_AND_3D = [OpenGLFeature]::new().jinit_OpenGLFeature_1('OpenGL 2D/3D')
        $this.OPENGL_AUTO_SELECT = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Auto Select')
        $this.OPENGL_MINIMUM = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Minimum')
        $this.OPENGL_AS_GAME_THREAD = [OpenGLFeature]::new().jinit_OpenGLFeature_1('As game thread')
        $this.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = [OpenGLFeature]::new().jinit_OpenGLFeature_1('As different threads')
        $this.IMAGE_COLOR_DEPTH_4444 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('4444')
        $this.IMAGE_COLOR_DEPTH_8888 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('8888')
        $this.IMAGE_COLOR_DEPTH_565 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('565')
        $this.OPENGL_COLOR_DEPTH_4444 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('4444')
        $this.OPENGL_COLOR_DEPTH_8888 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('8888')
        $this.OPENGL_COLOR_DEPTH_565 = [OpenGLFeature]::new().jinit_OpenGLFeature_1('565')
        $this.OPENGL_DRAW_TEXTURE = [OpenGLFeature]::new().jinit_OpenGLFeature_1('GL_OES_draw_texture')
        $this.OPENGL_VERTEX_BUFFER_OBJECT = [OpenGLFeature]::new().jinit_OpenGLFeature_1('vertex_buffer_object')
        $this.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Simple Object3d Processor')
        $this.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Complex Object3d Processor')
        $this.OPENGL_SIMPLE_TEXTURE_PROCESSOR = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Simple Texture Processor')
        $this.OPENGL_COMPLEX_TEXTURE_PROCESSOR = [OpenGLFeature]::new().jinit_OpenGLFeature_1('Complex Texture Processor')
    }
    static [object] getInstance_0() {
        return [OpenGLFeatureFactory]::instance
        return $null
    }
    [object] jinit_OpenGLFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLFeatureFactory()
        return $this
    }
}


