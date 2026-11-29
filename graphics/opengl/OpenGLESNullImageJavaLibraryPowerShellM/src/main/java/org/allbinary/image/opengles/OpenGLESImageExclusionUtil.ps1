# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImageExclusionUtil : JObject {
    [object] $list = $null
    static [object] $instance = $null

    static OpenGLESImageExclusionUtil() {
        [OpenGLESImageExclusionUtil]::instance = [OpenGLESImageExclusionUtil]::new().jinit_OpenGLESImageExclusionUtil_0()
    }

    [void] initFields_OpenGLESImageExclusionUtil() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_OpenGLESImageExclusionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLESImageExclusionUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLESImageExclusionUtil]::instance
        return $null
    }
    [object] isCustomScaling_1($image) {
        return $false
        return $null
    }
}


