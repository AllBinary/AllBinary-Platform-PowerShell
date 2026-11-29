# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLOptions : JObject {

    [void] initFields_OpenGLOptions() {
    }

    [object] jinit_OpenGLOptions_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLOptions()
        return $this
    }
    [void] init_0() {
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1($openGLFeatureFactory.OPENGL_OPTIONS)) {
            $openGLMultipleList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $openGLMultipleList.add_1($openGLFeatureFactory.OPENGL)
            [GameFeatureChoiceGroups]::getMultipleInstance_0().add_2('OpenGL (Complete Restart)', $openGLMultipleList)
            $openGLVersionSelectorMultipleList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $openGLVersionSelectorMultipleList.add_1($openGLFeatureFactory.OPENGL_AUTO_SELECT)
            $openGLVersionSelectorMultipleList.add_1($openGLFeatureFactory.OPENGL_MINIMUM)
            [GameFeatureChoiceGroups]::getExclusiveInstance_0().add_2('OpenGL Version Selector', $openGLVersionSelectorMultipleList)
            $openGLImageColorMultipleList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $openGLImageColorMultipleList.add_1($openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            $openGLImageColorMultipleList.add_1($openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
            [GameFeatureChoiceGroups]::getExclusiveInstance_0().add_2('OpenGL Image Color RGBA', $openGLImageColorMultipleList)
        }
    }
}


